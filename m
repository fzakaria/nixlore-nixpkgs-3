From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apr has unnecessary packages in its closure
Date: Sun, 29 Sep 2013 21:51:26 +0000
Message-ID: <70.c25330095@nixpkgs.nixlore.dev>
In-Reply-To: <70@nixpkgs.nixlore.dev>
References: <70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70#issuecomment-25330095
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there's a clean way to fix this.  The apr-1-config manpage has an --apr-libtool option (documented on its manpage) that is supposed to print the path to "APR's libtool".  Unless we're going to break the apr-1-config tool, it looks like libtool has to be part of, or at least a dependency of, apr.

There's semi-related discussion at https://bugs.archlinux.org/task/4624 ,  but that's only about renaming the ugly "${prefix}/build-1" directory.
