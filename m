From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pure-eval: convert to finalAttrs
Date: Mon, 02 Nov 2026 21:43:57 +0000
Message-ID: <578073.rc4448139423@nixpkgs.nixlore.dev>
In-Reply-To: <578073.patch.836a9b905c9c@nixpkgs.nixlore.dev>
References: <578073@nixpkgs.nixlore.dev> <578073.patch.836a9b905c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578073#discussion_r4448139423
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102214357.jXagu6mfkSfoQnURQOIdxlhsaxtRuaD15IB8wSIp2tI@z>

> diff --git a/pkgs/development/python-modules/pure-eval/default.nix b/pkgs/development/python-modules/pure-eval/default.nix
> @@ -7,16 +7,17 @@
> [...]
>  
> -buildPythonPackage rec {
> +buildPythonPackage (finalAttrs: {
>    pname = "pure-eval";
> -  version = "0.2.3";
> +  version = "0.2.4";
>    format = "setuptools";
> +  __structuredAttrs = true;

Ah, this should be removed now.
