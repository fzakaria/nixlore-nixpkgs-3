From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-utils: enable strictDeps, structuredAttrs, use bashNonInteractive
Date: Sat, 02 Jan 2027 14:42:23 +0000
Message-ID: <608719.rc5122855409@nixpkgs.nixlore.dev>
In-Reply-To: <608719.patch.234861087960@nixpkgs.nixlore.dev>
References: <608719@nixpkgs.nixlore.dev> <608719.patch.234861087960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608719#discussion_r5122855409
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
> @@ -137,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
>      solutions = [
>        {
>          scripts = [ "bin/xdg-desktop-icon" ];
> -        interpreter = "${bash}/bin/bash";
> +        interpreter = "${lib.getExe bashNonInteractive}";

```suggestion
        interpreter = lib.getExe bashNonInteractive;
```
Would also work
