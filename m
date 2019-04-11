From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: init at 0.4.0
Date: Thu, 11 Apr 2019 20:34:17 +0000
Message-ID: <59306.c482301024@nixpkgs.nixlore.dev>
In-Reply-To: <59306@nixpkgs.nixlore.dev>
References: <59306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59306#issuecomment-482301024
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow this fails during the tests:

```
$ nix-build -A pkgs.just .
...

failures:

---- justfile::test::run_shebang stdout ----
thread 'justfile::test::run_shebang' panicked at 'expected a code run error, but got: error: Recipe `a` with shebang `#!/usr/bin/env sh` execution error: No such file or directory (os error 2)', src/justfile.rs:257:16
note: Run with `RUST_BACKTRACE=1` environment variable to display a backtrace.


failures:
    justfile::test::run_shebang

test result: FAILED. 91 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out
```
