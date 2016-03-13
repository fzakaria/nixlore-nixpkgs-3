From: "dckc" <dckc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Tortoisehg 3.7.1 and icon_path fix
Date: Sun, 13 Mar 2016 19:55:07 +0000
Message-ID: <13523.c196037412@nixpkgs.nixlore.dev>
In-Reply-To: <13523@nixpkgs.nixlore.dev>
References: <13523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13523#issuecomment-196037412
X-GitHub-Login: dckc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried `installFlags = ["--root" "$out"]` but it doesn't work. It looks like `--root` is an install-time thing just like `--prefix` but the `sharedir` needs to be known **at build time**.

When I take `qscintilla` out of `pythonPath` I get `ImportError: No module named Qsci`.

I don't understand how to not pass the whole `pkgs` when it's used in the default expression `pythonPackages ? pkgs.python27Packages`. I tried taking it out of the argument list but I kept getting `undefined variable ‘pkgs’`.
