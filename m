From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:01:47 +0000
Message-ID: <513364.rc3408669434@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.ed6ebdb1540f@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.ed6ebdb1540f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408669434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613220147.4ixmdWdc7zVyAMlAitcQ27VMhrxbnMHnrMAa3TqNrB4@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  preFixup =
> +    let
> +      inherit (lib.strings) concatMapStringsSep escapeShellArgs optionalString;
> +
> +      ldLibraryPath = lib.strings.makeLibraryPath [ libx11 ];
> +      path = lib.strings.makeBinPath [

```suggestion
      ldLibraryPath = lib.makeLibraryPath [ libx11 ];
      path = lib.makeBinPath [
```
