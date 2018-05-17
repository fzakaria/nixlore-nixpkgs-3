From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Enable on macOS
Date: Thu, 17 May 2018 23:34:24 +0000
Message-ID: <40641.rc189130330@nixpkgs.nixlore.dev>
In-Reply-To: <40641.patch.0828bc5b1fc9@nixpkgs.nixlore.dev>
References: <40641@nixpkgs.nixlore.dev> <40641.patch.0828bc5b1fc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40641#discussion_r189130330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/base.nix b/pkgs/misc/emulators/wine/base.nix
> @@ -115,4 +121,6 @@ stdenv.mkDerivation ((lib.optionalAttrs (! isNull buildScript) {
>      description = "An Open Source implementation of the Windows API on top of X, OpenGL, and Unix";
>      maintainers = with stdenv.lib.maintainers; [ avnik raskin bendlas ];
>    };
> -})
> +  } // lib.optionalAttrs stdenv.isDarwin {
> +    hardeningDisable = [ "fortify" ];

`hardeningDisable` can go up above with a `lib.optional`. This isn't a mass rebuild, right?
