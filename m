From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-disk-image.nix: Handle cptofs error explicitly
Date: Sat, 14 Mar 2020 03:07:22 +0000
Message-ID: <67493.rc392551267@nixpkgs.nixlore.dev>
In-Reply-To: <67493.patch.60c8cf4e02f2@nixpkgs.nixlore.dev>
References: <67493@nixpkgs.nixlore.dev> <67493.patch.60c8cf4e02f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67493#discussion_r392551267
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -185,7 +185,8 @@ let format' = format; in let
>        --system ${config.system.build.toplevel} --channel ${channelSources} --substituters ""
>  
>      echo "copying staging root to image..."
> -    cptofs -p ${optionalString (partitionTableType != "none") "-P ${rootPartition}"} -t ${fsType} -i $diskImage $root/* /
> +    cptofs -p ${optionalString (partitionTableType != "none") "-P ${rootPartition}"} -t ${fsType} -i $diskImage $root/* / ||
> +      (echo "ERROR: cptofs failed. diskSize might be too small for closure."; exit 1)

```suggestion
      (echo >&2 "ERROR: cptofs failed. diskSize might be too small for closure."; exit 1)
```
