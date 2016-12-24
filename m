From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jdk8: Allow selection of specific update+build
Date: Sat, 24 Dec 2016 14:59:52 +0000
Message-ID: <21392.rc93818045@nixpkgs.nixlore.dev>
In-Reply-To: <21392.patch.881bd23c422f@nixpkgs.nixlore.dev>
References: <21392@nixpkgs.nixlore.dev> <21392.patch.881bd23c422f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21392#discussion_r93818045
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -6,6 +6,15 @@
> [...]
> +, jdk8sha ? "1zqqy5gzrx7f438j5pjdavj41plb04p6b1ikspksrgnhs5wrrr02"
> +, langtoolssha ? "0hhsm23mxvjxmf0jxlhm57s203k88s8xbmk71l8zlnjsz88ni4gx"
> +, hotspotsha ? "1r4a52brsg1xd2dc2b8lzd4w4yvcjdmj9a6avjihx1hpgcs4xzd1"
> +, corbasha ? "0ixa6kdqkiq83817qdymiy772449iva11rh3pr68qpfnmbx1zzil"
> +, jdksha ? "1kw4h3j93cvnlzh0vhj4xxdm90bk7hfg6kpqk09x0a12whh2ww3h"
> +, jaxwssha ? "0wrj3jyv3922m3pxfg0i9c3ap71b0rass7swvhi996c029rd12r7"
> +, jaxpsha ? "0b743mygzdavdd59l98b3l6a03dihs4ipd1xlpkacy778wzpr59d"
> +, nashornsha ? "10wkshhzj15wvx7i53dbkwi85f4fbbxi26zphr5b6daf3ib0hind"

Do these versions belong together? It's probably a bit nicer to put all these in an attribute set, if it doesn't really make sense to override them separately.

It would also make it easier to add a `fetchOpenJDK` helper function.
