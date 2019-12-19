From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] arrow-cpp: add pkgsStatic support
Date: Thu, 19 Dec 2019 22:01:04 +0000
Message-ID: <75798.rc360139133@nixpkgs.nixlore.dev>
In-Reply-To: <75798.rc358603245@nixpkgs.nixlore.dev>
References: <75798@nixpkgs.nixlore.dev> <75798.rc358603245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75798#discussion_r360139133
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -67,25 +68,29 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    cmakeFlags = [
> -    "-DARROW_BUILD_TESTS=ON"
> +    "-DARROW_BUILD_TESTS=${if static then "OFF" else "ON"}"

I just disabled options until it worked at first. I updated the commit and this is no longer an issue.
