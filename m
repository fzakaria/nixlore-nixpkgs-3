From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Sun, 26 Mar 2017 16:11:41 +0000
Message-ID: <24347.rc108064396@nixpkgs.nixlore.dev>
In-Reply-To: <24347.patch.50d964d105d3@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.patch.50d964d105d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r108064396
X-GitHub-Login: Mic92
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

I would put quotes around arguments:

```
${concatMapStringsSep "\n" (manifest: ''
  cp '${manifest}' "./.repo/local_manifests/$(stripHash '${manifest}'; echo $strippedName)"
'') local_manifests}
```

because strings are supplied by user.
