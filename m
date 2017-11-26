From: "MikePlayle" <MikePlayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: init at 2.7.4
Date: Sun, 26 Nov 2017 13:48:23 +0000
Message-ID: <32073.rc153070895@nixpkgs.nixlore.dev>
In-Reply-To: <32073.rc153068476@nixpkgs.nixlore.dev>
References: <32073@nixpkgs.nixlore.dev> <32073.rc153068476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32073#discussion_r153070895
X-GitHub-Login: MikePlayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libamqpcpp/default.nix b/pkgs/development/libraries/libamqpcpp/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +    name = "libamqpcpp-2.7.4";
> +
> +    src = fetchurl {

This looks much more suitable - thank you!
It appears to download the same file, but calculates a different hash for it; is this expected?
