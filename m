From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkspiffs: init at 0.2.3
Date: Thu, 20 Sep 2018 18:16:20 +0000
Message-ID: <46674.rc219267044@nixpkgs.nixlore.dev>
In-Reply-To: <46674.patch.0ba5ec5cebb7@nixpkgs.nixlore.dev>
References: <46674@nixpkgs.nixlore.dev> <46674.patch.0ba5ec5cebb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46674#discussion_r219267044
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mkspiffs/presets.nix b/pkgs/tools/filesystems/mkspiffs/presets.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchgit, git }:
> +
> +let
> +  buildMkspiffs = overrides : import ./default.nix (
> +    { inherit stdenv fetchgit git; } // overrides
> +  );

I suggest doing this instead along with the above change:

```nix
{ lib, mkspiffs }:

lib.mapAttrs (name: { extraBuildFlags }:
  (mkspiffs.override {
    buildConfigName = name;
  }).overrideAttrs (drv: {
    buildFlags = drv.buildFlags ++ extraBuildFlags;
  })
) {
  arduino-esp32 = {
    extraBuildFlags = [ "-DSPIFFS_OBJ_META_LEN=4" ];
  };

  # ...
}
```
