From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Bash completions for ZFS.
Date: Wed, 12 Jun 2019 01:49:53 +0000
Message-ID: <62986.rc292720584@nixpkgs.nixlore.dev>
In-Reply-To: <62986.patch.9406779499a5@nixpkgs.nixlore.dev>
References: <62986@nixpkgs.nixlore.dev> <62986.patch.9406779499a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62986#discussion_r292720584
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -130,6 +130,9 @@ let
>  
>          # Remove tests because they add a runtime dependency on gcc
>          rm -rf $out/share/zfs/zfs-tests
> +
> +        # Add Bash completions.
> +        install -v -m444 -D contrib/bash_completion.d/zfs $out/etc/bash_completion.d/zfs

```suggestion
        install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d/zfs
```
the advantage of using `$out/share/bash-completion/completions` is that bash loads those on demand.
Besides that, LGTM
