From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_build-bazel-package:_switch_hash_mode_to_?= =?utf-8?q?=E2=80=9Cflat=E2=80=9D?=
Date: Sat, 09 May 2020 02:08:05 +0000
Message-ID: <87314.rc422441106@nixpkgs.nixlore.dev>
In-Reply-To: <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
References: <87314@nixpkgs.nixlore.dev> <87314.patch.1e19cc37bd7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87314#discussion_r422441106
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -120,17 +120,17 @@ in stdenv.mkDerivation (fBuildAttrs // {
> [...]
>        runHook postInstall
>      '';
>  
>      dontFixup = true;
>      allowedRequisites = [];
>  
> -    outputHashMode = "recursive";
> +    outputHashMode = "flat";

```suggestion
```
You can just delete this, since it's the default.
