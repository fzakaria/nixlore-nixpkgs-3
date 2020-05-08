From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-opengl: fix dynamic loading of libraries
Date: Fri, 08 May 2020 17:13:18 +0000
Message-ID: <87281.c625921174@nixpkgs.nixlore.dev>
In-Reply-To: <87281@nixpkgs.nixlore.dev>
References: <87281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87281#issuecomment-625921174
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package (or perhaps the guile package setup hooks, as the libraries are in lib/guile/2.2/ccache/*) has a bug where the compiled objects aren't loaded by guile, so I'll investigate that further.

In the meanwhile, you can test it with https://raw.githubusercontent.com/guildhall/guile-opengl/master/examples/particle-system/vbo.scm, e.g.

```
$ wget https://raw.githubusercontent.com/guildhall/guile-opengl/master/examples/particle-system/vbo.scm
$ nix-shell -p guile guile-opengl -I nixpkgs=`pwd` # wherever the checkout is
$ export GUILE_LOAD_COMPILED_PATH=${GUILE_LOAD_COMPILED_PATH/share\/guile\/site\/2.2/lib\/guile\/2.2\/ccache}
$ guile vbo.scm
```

(I have tested it, it now works, it didn't work previously.)
