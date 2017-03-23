From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Thu, 23 Mar 2017 10:47:58 +0000
Message-ID: <24239.rc107637054@nixpkgs.nixlore.dev>
In-Reply-To: <24239@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107637054
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitrepo/default.nix b/pkgs/build-support/fetchgitrepo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +localManifests ? [] }:
> +
> +assert repoRepoRev != "" -> repoRepoURL != "";
> +
> +stdenv.mkDerivation {
> +  inherit name cacert;
> +  buildCommand = with stdenv.lib; ''
> +  mkdir ./.repo

Indentation is wrong here.
