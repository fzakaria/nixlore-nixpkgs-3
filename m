From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: build with meson
Date: Fri, 15 Mar 2019 19:01:08 +0000
Message-ID: <56199.rc266112048@nixpkgs.nixlore.dev>
In-Reply-To: <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
References: <56199@nixpkgs.nixlore.dev> <56199.patch.1141c6f5f854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56199#discussion_r266112048
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -36,16 +35,16 @@ let
> [...]
>      then ["nouveau"]
> -    else ["i915" "i965" "nouveau" "radeon" "r200"]);
> +    else ["i915" "i965" "nouveau" "r200"]);
>    defaultVulkanDrivers =
>      optionals stdenv.isLinux (if (stdenv.isAarch32 || stdenv.isAarch64)
>      then []
> -    else ["intel"] ++ lib.optional enableRadv "radeon");
> +    else ["intel"]);

My diff looked like this:

```diff
-    else ["intel"] ++ lib.optional enableRadv "radeon");
+    else ["intel"] ++ lib.optional enableRadv "amd");
```
