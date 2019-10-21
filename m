From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 08:16:34 +0000
Message-ID: <70352.rc336886776@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc336808173@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc336808173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r336886776
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3504,6 +3504,7 @@ in
>    gnupg22 = callPackage ../tools/security/gnupg/22.nix {
>      pinentry = if stdenv.isDarwin then pinentry_mac else pinentry;
>    };
> +  gnupg-minimal = callPackage ../tools/security/gnupg/minimal.nix { };

personally, I'd go with defining an overridden gnupg in a let-expression inside the systemd derivation to not clutter `all-packages.nix` further…

However, people might want to pass another gnupg to build systemd, so it might make sense to do the override in `all-packages.nix`, and pass the overridden `gnupg =` down to `callPackage`.
