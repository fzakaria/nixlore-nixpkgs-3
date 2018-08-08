From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ckb/ckb-next: 0.2.9 -> 0.3.2, and cleanup
Date: Wed, 08 Aug 2018 03:22:47 +0000
Message-ID: <40043.rc208445939@nixpkgs.nixlore.dev>
In-Reply-To: <40043.patch.81178785c95e@nixpkgs.nixlore.dev>
References: <40043@nixpkgs.nixlore.dev> <40043.patch.81178785c95e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40043#discussion_r208445939
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1768,7 +1768,8 @@ with pkgs;
>  
>    checkbashisms = callPackage ../development/tools/misc/checkbashisms { };
>  
> -  ckb = libsForQt5.callPackage ../tools/misc/ckb { };
> +  ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
> +  ckb = ckb-next; # alias retained for backwards compatibility

Please move the alias to `pkgs/top-level/aliases.nix`.

(A bunch of aliases are marked as `TODO: move to aliases.nix` in this file.)
