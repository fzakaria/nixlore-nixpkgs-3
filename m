From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libnabo and libpointmatcher
Date: Thu, 22 Sep 2016 11:57:13 +0000
Message-ID: <18837.rc80024630@nixpkgs.nixlore.dev>
In-Reply-To: <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
References: <18837@nixpkgs.nixlore.dev> <18837.patch.295efa10624e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18837#discussion_r80024630
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnabo/default.nix b/pkgs/development/libraries/libnabo/default.nix
> @@ -0,0 +1,31 @@
> +{stdenv, fetchgit, cmake, eigen, boost}:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.0.6";
> +  name = "libnabo-${version}";
> +
> +  src = fetchgit {

Please use `fetchFromGitHub` [see manual](https://nixos.org/nixpkgs/manual/#sec-sources)
