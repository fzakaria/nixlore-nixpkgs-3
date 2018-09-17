From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Mon, 17 Sep 2018 16:04:26 +0000
Message-ID: <46756.rc218130174@nixpkgs.nixlore.dev>
In-Reply-To: <46756.rc217946335@nixpkgs.nixlore.dev>
References: <46756@nixpkgs.nixlore.dev> <46756.rc217946335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756#discussion_r218130174
X-GitHub-Login: LnL7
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

No that's not a thing AFAIK, this is a pretty common approach to skip unpacking and it's better than setting phases directly. But we have dont* variants of most other phases, it would make sense to add it.
