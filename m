From: "drdaeman" <drdaeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go static compilation is broken
Date: Tue, 18 Jul 2017 11:15:25 +0000
Message-ID: <15399.c316033203@nixpkgs.nixlore.dev>
In-Reply-To: <15399@nixpkgs.nixlore.dev>
References: <15399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15399#issuecomment-316033203
X-GitHub-Login: drdaeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is not StackOverflow, but I think I'll still write this comment - just in case someone else would find this issue from a search engine of their liking (that's how I came here).

If `go build -ldflags "-s -w -linkmode external -extldflags -static"` fails on NiOS, telling `cannot find -lpthread` and `cannot find -lc` - it's because the linker can't find static glibc to link with. You need to have `glibc.static` in your environment (and have `CFLAGS`/`LDFLAGS` adjusted accordingly).

One way to achieve this is to have something like the following as `shell.nix`, run `nix-shell` and then run `go build`/`make`/whatever:

    with import <nixpkgs> {}; {
      devEnv = stdenv.mkDerivation {
        name = "dev";
        buildInputs = [ stdenv git go glibc.static ];
        CFLAGS="-I${pkgs.glibc.dev}/include";
        LDFLAGS="-L${pkgs.glibc}/lib";
      };
    }
