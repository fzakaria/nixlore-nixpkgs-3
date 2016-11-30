From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Riemann should produce an executable `riemann` command
Date: Wed, 30 Nov 2016 18:56:07 +0000
Message-ID: <20821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20821
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of the `riemann` derivation looks like this:

```
/nix/store/6ddriyskgn8mc0v5zbjs7m2nfm79scam-riemann-0.2.9
└── share
    └── java
        └── riemann.jar
```

In addition to just the jar, it'd be nice to include a `bin/riemann`. There are cases where you want to run Riemann from a command prompt, e.g. when debugging a config file with `riemann test`.

A basic one could looks something like

```nix
''
  java -jar ${riemann}/share/java/riemann.jar "$@"
''
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20821
