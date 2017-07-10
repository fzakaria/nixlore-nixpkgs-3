From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Mon, 10 Jul 2017 01:18:17 +0000
Message-ID: <27174.c313979156@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-313979156
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not the `qmake` hook specifically, it actually belongs to `qtbase`.

Qt *absolutely cannot* tolerate having different modules installed in different prefixes. At the start of each build, we link all the active modules for the current build into a temporary location. Then we lie to Qt and pretend it was installed to that temporary prefix. The only alternative is going back to building all Qt modules as one giant monster package.

The temporary prefix is supposed be in `$TMP` created using `mktemp -d`, which should always be writable. I don't know why it is created in your current directory.
