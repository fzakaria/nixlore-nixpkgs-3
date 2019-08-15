From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Thu, 15 Aug 2019 07:52:08 +0000
Message-ID: <66528.rc314206729@nixpkgs.nixlore.dev>
In-Reply-To: <66528.rc313598571@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.rc313598571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r314206729
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/darwin-libutil.patch b/pkgs/development/interpreters/python/cpython/3.7/darwin-libutil.patch
> @@ -0,0 +1,23 @@
> +diff --git a/Modules/posixmodule.c b/Modules/posixmodule.c

python3 is now required for building glibc. When python is built in bootstrap phase fetchpatch causes infinite recursion. I've solved this by including patch in nixpkgs source. Other ideas are welcomed.
