From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Tue, 28 Mar 2017 00:36:05 +0000
Message-ID: <24347.rc108312242@nixpkgs.nixlore.dev>
In-Reply-To: <24347.rc108064396@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.rc108064396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r108312242
X-GitHub-Login: 7c6f434c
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

I think technically a path with a space in `name` can exist in Nix. And the user can create it easily. I don't think NixPkgs is anywhere close to being space-clean, though…
