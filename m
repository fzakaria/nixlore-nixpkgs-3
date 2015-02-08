From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 13:46:21 +0000
Message-ID: <6227.c73411390@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73411390
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
let
  pkgs = import <nixpkgs> {};
in
pkgs.stdenv.mkDerivation {
  name = "foo-0";
  unpackPhase = ":";
  doCheck = true;
  checkPhase = ''
    # Run some programs that compute lots of stuff and output a test
    # script as a result.
    echo >$TMPDIR/run-tests  '#! /usr/bin/env bash'
    echo >>$TMPDIR/run-tests 'exit 0'
    chmod +x $TMPDIR/run-tests
    $TMPDIR/run-tests
  '';
  installPhase = "install -D /dev/null $out/ok:";
}
```
