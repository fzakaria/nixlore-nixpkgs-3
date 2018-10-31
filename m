From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-system-tarball.sh: double quote to prevent globbing and word splitting.
Date: Wed, 31 Oct 2018 08:27:13 +0000
Message-ID: <49427.rc229599266@nixpkgs.nixlore.dev>
In-Reply-To: <49427.rc229120249@nixpkgs.nixlore.dev>
References: <49427@nixpkgs.nixlore.dev> <49427.rc229120249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49427#discussion_r229599266
X-GitHub-Login: dingxiangfei2009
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

Maybe an `eval "$extraCommands"` would do?
