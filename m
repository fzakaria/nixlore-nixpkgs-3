From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Sun, 17 Feb 2019 00:04:53 +0000
Message-ID: <55741.rc257482415@nixpkgs.nixlore.dev>
In-Reply-To: <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482415
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ledger.nix b/nixos/modules/hardware/ledger.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.ledger;
> +
> +  udevRules = pkgs.stdenv.mkDerivation {
> +    name = "ledger-udev-rules";

This needs to have a version. Since it's not a release and just a commit from this repo, it can be formatted like
```suggestion
    pname = "ledger-udev-rules";
    version = "unstable-YYYY-MM-DD"
```

> If a package is not a release but a commit from a repository, then the version part of the name must be the **date of that (fetched) commit**. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23". 

Also using `pname` is preferred now.
