From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Mon, 17 Sep 2018 04:16:38 +0000
Message-ID: <46756.rc217946335@nixpkgs.nixlore.dev>
In-Reply-To: <46756.patch.88a969d1b764@nixpkgs.nixlore.dev>
References: <46756@nixpkgs.nixlore.dev> <46756.patch.88a969d1b764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756#discussion_r217946335
X-GitHub-Login: matthewbauer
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

I think it's better to do ```dontUnpack``` instead of this kind of weird trick.
