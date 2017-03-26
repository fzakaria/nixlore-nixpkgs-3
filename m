From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Sun, 26 Mar 2017 23:54:32 +0000
Message-ID: <24347.rc108076159@nixpkgs.nixlore.dev>
In-Reply-To: <24347.rc108064396@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.rc108064396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r108076159
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
> @@ -18,19 +39,21 @@ in
> [...]
> +    mkdir .repo
> +    ${optionalString (local_manifests != []) ''
>      mkdir ./.repo/local_manifests
> -    for local_manifest in ${concatMapStringsSep " " toString localManifests}
> +    for local_manifest in ${concatMapStringsSep " " toString local_manifests}
> +
>      do
>        cp $local_manifest ./.repo/local_manifests/$(stripHash $local_manifest; echo $strippedName)

But they are paths, not strings
