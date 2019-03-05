From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Tue, 05 Mar 2019 03:51:03 +0000
Message-ID: <52096.c469526394@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-469526394
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I know everybody is doing this, but I'm really not a fan of making an arbitrary set of config values NixOS options. Instead see what I've done in #45470, that is, adding a single `config` option of a flexible type representing the configuration format. You can then set arbitrary config values comfortably through it, without the need for a NixOS option for everything.

This has the advantages:
- *All* configuration values get properly merged and can be inspected via the `config` argument
- Detached from upstream
  - No need to add/remove/change configuration values on upstream changes
  - No need to document all the values, the docs can stay localized in the place where they belong (upstream)
  - No need to copy upstream defaults which might change later (this could be solved with `nullOr ...` but that's kinda ugly)
- No option bloat, NixOS evaluation time after all is still linear in the number of available options, even if you only use a fraction of them.
- Simpler to implement and the module stays small and manageable
- You can always add more options later if they're needed, but you can never take options away without (probably) at least one person being annoyed over it.

There are also a couple disadvantages, namely:
- Can't type check everything as easily
- Options for the package aren't as discoverable as others in the NixOS options manual.

But I think the advantages outweigh the disadvantages. Please consider doing this instead, I'd really love to see it being used more in nixpkgs :)
