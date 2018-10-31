From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] make-system-tarball.sh: double quote to prevent globbing and word splitting.
Date: Wed, 31 Oct 2018 07:27:48 +0000
Message-ID: <49427.rc229586332@nixpkgs.nixlore.dev>
In-Reply-To: <49427.patch.450c8ea19614@nixpkgs.nixlore.dev>
References: <49427@nixpkgs.nixlore.dev> <49427.patch.450c8ea19614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49427#discussion_r229586332
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
> @@ -1,9 +1,9 @@
> -source $stdenv/setup
> +source "$stdenv/setup"
>  
>  sources_=($sources)
>  targets_=($targets)
>  
> -echo $objects
> +echo "$objects"

Suggesting to :scissors: this line altogether. This is only for debugging, I believe.
