From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 25 Apr 2026 16:21:10 +0000
Message-ID: <513364.rc3142229466@nixpkgs.nixlore.dev>
In-Reply-To: <513364@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3142229466
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260425162110.fJzjfIrqjKu1STdNwtg5ixnkuCcmVVdD6Lr_dIcasMA@z>

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  tcl,
> +  tk,
> +}:
> +
> +let
> +  inherit (lib.versions) majorMinor;
> +in
> +tcl.mkTclDerivation rec {

Since #512443 we can use the finalAttrs pattern
```suggestion
tcl.mkTclDerivation (finalAttrs: {
```
