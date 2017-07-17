From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add system.copySystemNixpkgs nixos option
Date: Mon, 17 Jul 2017 05:44:42 +0000
Message-ID: <27313.c315672117@nixpkgs.nixlore.dev>
In-Reply-To: <27313@nixpkgs.nixlore.dev>
References: <27313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27313#issuecomment-315672117
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc IMO, adding to `NIX_PATH` should be a separate option (that would also enable this option of course). Two reasons for this:

* You may want to use this option only for backup purposes. Then, you don't want `NIX_PATH` to be modified
* Adding to `NIX_PATH` makes `nix-env` and `nix-build` inconsistent: `nix-env` uses `~/.nix-defexpr` and not `NIX_PATH`
