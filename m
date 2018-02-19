From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Mon, 19 Feb 2018 15:25:42 +0000
Message-ID: <35075.rc169106541@nixpkgs.nixlore.dev>
In-Reply-To: <35075.rc168965852@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev> <35075.rc168965852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#discussion_r169106541
X-GitHub-Login: oxij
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

I don't like this part too. I would prefer for check-meta to give that error. Hence lazy `fetchurl` patch. But its ugly.
