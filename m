From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-system-tarball.sh: double quote to prevent globbing and word splitting.
Date: Mon, 29 Oct 2018 22:24:01 +0000
Message-ID: <49427.rc229120249@nixpkgs.nixlore.dev>
In-Reply-To: <49427.patch.450c8ea19614@nixpkgs.nixlore.dev>
References: <49427@nixpkgs.nixlore.dev> <49427.patch.450c8ea19614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49427#discussion_r229120249
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -35,26 +35,26 @@ done
> [...]
> -        ln -s $object ./$symlink
> +        mkdir -p $(dirname ./"$symlink")
> +        ln -s "$object" ./"$symlink"
>      fi
>  done
> 
> -$extraCommands
> +"$extraCommands"

The others look good but I think this one needs to be left unquoted. For instance this script fails in bash:

```
> extraCommands='echo 1'
> "$extraCommands"
test.sh: line 3: echo 1: command not found
```

Because it thinks echo 1 is a path name.
