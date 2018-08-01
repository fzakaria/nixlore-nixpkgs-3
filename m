From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 17:55:01 +0000
Message-ID: <44308.rc206974624@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#discussion_r206974624
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -22,6 +23,5 @@ stdenv.mkDerivation rec {
>      homepage = http://www.nongnu.org/lzip/lzip.html;
>      description = "A lossless data compressor based on the LZMA algorithm";
>      license = stdenv.lib.licenses.gpl3Plus;
> -    platforms = stdenv.lib.platforms.unix;

`platforms.all`, otherwise Hydra stops building it.
