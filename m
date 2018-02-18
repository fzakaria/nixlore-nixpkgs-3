From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Sun, 18 Feb 2018 21:16:22 +0000
Message-ID: <35075.rc168965852@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#discussion_r168965852
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/platform-tools.nix b/pkgs/development/mobile/androidenv/platform-tools.nix
> @@ -1,26 +1,33 @@
> [...]
> +
> +  src = fetchurl ({
> +    meta = {
> +      description = "Android Platform Tools: adb, fastboot, systrace, etc";
> +      license = licenses.gpl2;
> +      platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    };
> +    url = "unsupported on ${stdenv.system}";

how is that error displayed? it might be better to add a `throw` keyword to make it more explicit.
