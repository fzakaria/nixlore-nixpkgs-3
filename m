From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compress-man-pages.sh broken by recent changes in 'master'
Date: Tue, 10 Jan 2017 11:42:44 +0000
Message-ID: <21777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21777
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following derivation used to work fine:

~~~
    ledgerEnv = self.stdenv.mkDerivation {
      name = "ledger-env-0";
      unpackPhase = ":";
      installPhase = ''
        mkdir -p $out/{bin,share}
        ln -sv ${self.ledger2}/bin/ledger $out/bin/ledger2
        ln -sv ${self.ledger3}/bin/ledger $out/bin/ledger3
        ln -sv ledger3 $out/bin/ledger
        ln -sv ${self.ledger3}/share/man $out/share/
      '';
    };
~~~

But now it's broken in current Nixpkgs `master`, giving the following error message:

~~~~
[...]
'/nix/store/9mwh4azklkq62ss1rrpl0v0pv928q76f-ledger-env-0/share/man' -> '/nix/store/9szv7hrhplvw8b931bqv5fgpza91vcvb-ledger-3.1.1/share/man'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9mwh4azklkq62ss1rrpl0v0pv928q76f-ledger-env-0
gzipping man pages in /nix/store/9mwh4azklkq62ss1rrpl0v0pv928q76f-ledger-env-0
/nix/store/cc7k5l8k7q0lqsanciz3q4mili9bwxpy-compress-man-pages.sh: line 13: /nix/store/9mwh4azklkq62ss1rrpl0v0pv928q76f-ledger-env-0/share/man/man1/ledger.1.gz.gz: Permission denied
rm: cannot remove '/nix/store/9mwh4azklkq62ss1rrpl0v0pv928q76f-ledger-env-0/share/man/man1/ledger.1.gz.gz': No such file or directory
builder for ‘/nix/store/ayhif4mj1zmvx6hij1nc79baas791gji-ledger-env-0.drv’ failed with exit code 1
error: build of ‘/nix/store/ayhif4mj1zmvx6hij1nc79baas791gji-ledger-env-0.drv’ failed
~~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21777
