From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Sun, 18 Aug 2019 08:54:15 +0000
Message-ID: <66528.rc314975055@nixpkgs.nixlore.dev>
In-Reply-To: <66528.rc313598571@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev> <66528.rc313598571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#discussion_r314975055
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.7/darwin-libutil.patch b/pkgs/development/interpreters/python/cpython/3.7/darwin-libutil.patch
> @@ -0,0 +1,23 @@
> +diff --git a/Modules/posixmodule.c b/Modules/posixmodule.c

Well, run-time closure reduction isn't important there, but reducing the build-time closure could speed up bootstrapping (though that by itself doesn't sound like a big deal to me).
