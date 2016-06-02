From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Thu, 02 Jun 2016 04:14:17 +0000
Message-ID: <15910.c223191232@nixpkgs.nixlore.dev>
In-Reply-To: <15910@nixpkgs.nixlore.dev>
References: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910#issuecomment-223191232
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On further investigation, In file `pkgs/development/libraries/glibc/locales.nix` the line `sed -i -e 's,^$(rtld-prefix) $(common-objpfx)locale/localedef,localedef --prefix='$TMPDIR',' ../glibc-2*/localedata/Makefile` is the one that is misbehaving. For some reason, the entire NIX store path gets added to $TMPDIR on executing this.
