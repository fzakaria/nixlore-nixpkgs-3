From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add licenses
Date: Thu, 18 Oct 2018 20:27:04 +0000
Message-ID: <48680.rc226453441@nixpkgs.nixlore.dev>
In-Reply-To: <48680.patch.804e86c00439@nixpkgs.nixlore.dev>
References: <48680@nixpkgs.nixlore.dev> <48680.patch.804e86c00439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48680#discussion_r226453441
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjson/default.nix b/pkgs/development/libraries/libjson/default.nix
> @@ -11,10 +11,15 @@ in stdenv.mkDerivation rec {
> [...]
> -  meta = {
> +
> +  meta = with stdenv.lib; {
>      homepage = http://libjson.sourceforge.net/;
>      description = "A JSON reader and writer";
> -    longDescription = "A JSON reader and writer which is super-effiecient and usually runs circles around other JSON libraries. It's highly customizable to optimize for your particular project, and very lightweight. For Windows, OSX, or Linux. Works in any language.";
> -    platforms = stdenv.lib.platforms.unix;
> +    longDescription = "A JSON reader and writer which is super-efficient and

If you use `"` instead of `''` it will not strip leading white-space from the description. Also I don't know if this important for `longDescription`.
