From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.mailman has unresolved dependency on urllib3
Date: Tue, 04 Feb 2020 15:52:12 +0000
Message-ID: <79222.c581975532@nixpkgs.nixlore.dev>
In-Reply-To: <79222@nixpkgs.nixlore.dev>
References: <79222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79222#issuecomment-581975532
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you still get this error with the following, please re-open, but I'm
going to close this for now because I suspect it will work (have tested
on multiple systems):

    NIX_PATH= nix-shell --pure -p mailman \
        --run 'cd $(mktemp -d); mailman --help' \
        -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/master

(the cd is because mailman likes to create a `var' directory in PWD.)
