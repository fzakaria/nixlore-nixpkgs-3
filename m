From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Mon, 17 Sep 2018 17:20:03 +0000
Message-ID: <46756.rc218155208@nixpkgs.nixlore.dev>
In-Reply-To: <46756.rc217946335@nixpkgs.nixlore.dev>
References: <46756@nixpkgs.nixlore.dev> <46756.rc217946335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756#discussion_r218155208
X-GitHub-Login: Ericson2314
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

I knew of the other `do*` and `dont*`s, but I thought there was none for `unpack`.
