From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Fri, 24 Mar 2017 02:44:14 +0000
Message-ID: <24239.rc107825803@nixpkgs.nixlore.dev>
In-Reply-To: <24239.patch.76e095c6c571@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev> <24239.patch.76e095c6c571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107825803
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
> @@ -0,0 +1,42 @@
> +{stdenv, git, gitRepo, gnupg ? null, cacert}:
> +{name, manifest, rev ? "HEAD", sha256 ? "", repoRepoURL ? "", repoRepoRev ? "", referenceDir ? "", 
> +localManifests ? [] }:
> +
> +assert repoRepoRev != "" -> repoRepoURL != "";
> +
> +stdenv.mkDerivation {
> +    inherit name cacert;

Indentation seems kinda wonky across this file
