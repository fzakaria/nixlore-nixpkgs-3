From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Mon, 17 Sep 2018 17:34:52 +0000
Message-ID: <46756.rc218159731@nixpkgs.nixlore.dev>
In-Reply-To: <46756.rc217946335@nixpkgs.nixlore.dev>
References: <46756@nixpkgs.nixlore.dev> <46756.rc217946335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756#discussion_r218159731
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/patch-shebangs/default.nix b/pkgs/test/patch-shebangs/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, runCommand }:
> +
> +let
> +  bad-shebang = stdenv.mkDerivation {
> +    name         = "bad-shebang";
> +    unpackPhase  = ":";

> Lose your unpack phase with this one weird trick. Maintainers hate it!
