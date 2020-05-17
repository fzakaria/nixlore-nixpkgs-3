From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpra wrapper breaks `xpra start`
Date: Sun, 17 May 2020 14:21:14 +0000
Message-ID: <41106.c629806184@nixpkgs.nixlore.dev>
In-Reply-To: <41106@nixpkgs.nixlore.dev>
References: <41106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41106#issuecomment-629806184
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comes down to the way Xpra will, when attached remotely, try to invoke itself through an automatically generated shell script in `$XDG_RUNTIME_DIR/xpra/run-xpra`. It looks at `sys.argv[0]`, which is set by the [Nixpkgs Python layer](https://github.com/NixOS/nixpkgs/blob/c19fa9be5efbe1eb98bb299f44db563aa249aaae/pkgs/development/interpreters/python/wrap-python.nix#L39) to the path to the innermost wrapper shell script rather than the Python script proper. I think this is orthogonal to the double wrapping issue. I'm going to test [this patch](https://gist.github.com/lourkeur/a1a105aef070a3a4c424b105d8eb4d04/revisions#diff-359c6d1c9466cac77081e29c3942a8bd)
