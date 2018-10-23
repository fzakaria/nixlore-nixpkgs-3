From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 16:59:35 +0000
Message-ID: <48843.rc227480652@nixpkgs.nixlore.dev>
In-Reply-To: <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev> <48843.patch.8ada6f6c468b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#discussion_r227480652
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jitterentropy/default.nix b/pkgs/development/libraries/jitterentropy/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub }:
> +stdenv.mkDerivation rec {
> +  name = "jitterenv-${version}";

It should be `jitterentropy-${version}` rather.
The name mismatch is probably why ofBorg eval failed
