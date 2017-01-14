From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 00:34:28 +0000
Message-ID: <21268.rc96100343@nixpkgs.nixlore.dev>
In-Reply-To: <21268.r16678743@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.r16678743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96100343
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -115,7 +115,19 @@ let
> [...]
> +      propagatedNativeBuildInputs__ = propagatedNativeBuildInputs;
> +    in let
> +      getNativeDrv = drv: drv.nativeDrv or drv;
> +      getCrossDrv = drv: drv.crossDrv or drv;
> +      nativeBuildInputs = map getNativeDrv nativeBuildInputs__;
> +      buildInputs = map getCrossDrv buildInputs__;
> +      propagatedBuildInputs = map getCrossDrv propagatedBuildInputs__;
> +      propagatedNativeBuildInputs = map getNativeDrv propagatedNativeBuildInputs__;

Why is this the better place to do the native/non-native resolution?
