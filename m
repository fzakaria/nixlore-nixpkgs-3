From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 18:22:04 +0000
Message-ID: <26805.rc124082780@nixpkgs.nixlore.dev>
In-Reply-To: <26805.rc124078174@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev> <26805.rc124078174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r124082780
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

I previously wrote http://nixos.org/nixpkgs/manual/#chap-cross documenting all 3 of these platforms, including acknowledging the rampant confusion they tend to sow.

I could link back to that documentation in every derivation that uses these, but I suspect that would be a great many links. I hope that long term, `buildPlatform`, `hostPlatform` and `targetPlatform` become as expected as `stdenv`, so no one would bat an eye at them.
