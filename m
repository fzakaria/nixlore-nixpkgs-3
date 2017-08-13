From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Overlays: allow overlays to be specified as a file
Date: Sun, 13 Aug 2017 15:10:12 +0000
Message-ID: <28228.c322047703@nixpkgs.nixlore.dev>
In-Reply-To: <28228@nixpkgs.nixlore.dev>
References: <28228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28228#issuecomment-322047703
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't these arguments apply equally to `config.nix`? That's not easy for tools to manage either.

As I said, I can see the value in having the imperative style around - it works nicely for users who are using nixpkgs primarily through `nix-env`. Arguably having to edit `config.nix` is also a bad workflow for those people.

However, there are also people who *want* to write down everything explicitly, even for their user configuration (look at the excitement over NixUP!). `overlays.nix` won't be used unless it's present, so you have to opt-in, at which point you should know what you're doing. I don't think it's too awkward for the rust-overlay installation instructions to say "Run this script; or, if you're using an explicit `overlays.nix`, add the overlay to it".

In short, perhaps this is a feature that's not going to be used by everyone, but I think there are a lot of people around who will want to use it.
