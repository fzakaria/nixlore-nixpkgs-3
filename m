From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guetzli: init at 1.0.1
Date: Thu, 15 Jun 2017 13:07:05 +0000
Message-ID: <26595.rc122197497@nixpkgs.nixlore.dev>
In-Reply-To: <26595.patch.089e80a5405a@nixpkgs.nixlore.dev>
References: <26595@nixpkgs.nixlore.dev> <26595.patch.089e80a5405a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26595#discussion_r122197497
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/guetzli/default.nix b/pkgs/applications/graphics/guetzli/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, libpng, fetchgit, pkgconfig }:
> +stdenv.mkDerivation {
> +  name = "guetzli-1.0.1";
> +  src = fetchgit {

Please use `fetchFromGitHub` like so, if it is possible to get rid of `fetchSubmodules = true`:
`src = fetchFromGitHub {
  owner = "google";
  repo = "guetzli";
  rev = "v${version}"
  sha256 = "…";
}`

To be able to do that, you have to declare `version` separately and make the attribute set recursive.
