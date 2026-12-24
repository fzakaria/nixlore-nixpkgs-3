From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: initialize mountd state files before startup
Date: Thu, 24 Dec 2026 03:02:41 +0000
Message-ID: <578120.rc5041378970@nixpkgs.nixlore.dev>
In-Reply-To: <578120.patch.851381b11d76@nixpkgs.nixlore.dev>
References: <578120@nixpkgs.nixlore.dev> <578120.patch.851381b11d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578120#discussion_r5041378970
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
> @@ -159,12 +159,16 @@ in
> [...]
> -      preStart = lib.optionalString cfg.createMountPoints ''
> -        # create export directories:
> -        # skip comments, take first col which may either be a quoted
> -        # "foo bar" or just foo (-> man export)
> -        sed '/^#.*/d;s/^"\([^"]*\)".*/\1/;t;s/[ ].*//' ${exports} \
> -        | xargs -d '\n' mkdir -p
> +      preStart = ''
> +        touch /var/lib/nfs/etab /var/lib/nfs/rmtab

```suggestion
        touch $STATE_DIRECTORY/etab $STATE_DIRECTORY/rmtab
```
