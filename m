From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 19:24:15 +0000
Message-ID: <26805.rc124097584@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124078174@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124078174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124097584
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv
>  , fetchurl, alsaLib
> -, buildPlatform, hostPlatform
> +, hostPlatform

@bjornfor I have considered that, and wobbled back and forth many times. It's a bit funny in that the stdenv is built from the previous stage, and needs *that stages's* platforms (e.g. what's the build platform of stdenv itself), but then `mkDerivation` obviously needs this stage's platforms. I do admit that, infrastructure aside, `stdenv.hostPlatform` would be easier. I guess despite what I said above about the arguments becoming idiomatic, I hope most derivations can work the same way regardless of cross compilation so such finessing wouldn't be *too* common :).

http://github.com/triton/triton puts then in `stdenv`, I learned recently. I should probably see how they do that, though they didn't make (as far as I can tell) anything like the bootstrapping overhaul I did the end of last year.
