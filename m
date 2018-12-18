From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest doesn't find xdist
Date: Tue, 18 Dec 2018 22:35:18 +0000
Message-ID: <45060.c448397355@nixpkgs.nixlore.dev>
In-Reply-To: <45060@nixpkgs.nixlore.dev>
References: <45060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45060#issuecomment-448397355
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still broken:
```
nix-build --no-out-link - <<'EOF'
with (import <nixpkgs-unstable> {});
let
  py = python3.withPackages (ps: with ps; [
    pytest
    pytest_xdist # broken
    pytestcov    # works
  ]);
in runCommand "_" { buildInputs = [ py ]; } ''
  pytest
''
EOF
```
Output: `plugins: cov-2.5.1`, xdist is missing.
