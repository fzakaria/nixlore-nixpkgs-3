From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Fri, 24 Mar 2017 01:55:08 +0000
Message-ID: <24239.rc107822070@nixpkgs.nixlore.dev>
In-Reply-To: <24239.rc107591118@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev> <24239.rc107591118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107822070
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitrepo/default.nix b/pkgs/build-support/fetchgitrepo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  mkdir ./.repo/local_manifests
> +  for local_manifest in ${concatMapStringsSep " " (x: "${x}") localManifests}
> +  do
> +    cp $local_manifest ./.repo/local_manifests/$(stripHash $local_manifest; echo $strippedName)
> +  done
> +
> +  export HOME=.repo
> +  repo init --manifest-url=${manifest} --manifest-branch=${rev} --depth=1 --no-clone-bundle''

How should the warning be presented?
