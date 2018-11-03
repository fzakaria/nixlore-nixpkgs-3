From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty: broken darwin build
Date: Sat, 03 Nov 2018 14:28:58 +0000
Message-ID: <49693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49693
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
builder for '/nix/store/ajwnb79524qjli5wflfdhvxya2a9p13p-alacritty-unstable-0.2.1.drv' failed with exit code 101; last 10 log lines:
  thread 'src/meter.rs - meter (line 21)' panicked at 'couldn't compile the test', librustdoc/test.rs:332:13
  note: Run with `RUST_BACKTRACE=1` for a backtrace.


  failures:
      src/meter.rs - meter (line 21)

  test result: FAILED. 0 passed; 1 failed; 3 ignored; 0 measured; 0 filtered out

  error: test failed, to rerun pass '--doc'
[0 built (1 failed)]
error: build of '/nix/store/ajwnb79524qjli5wflfdhvxya2a9p13p-alacritty-unstable-0.2.1.drv' failed
```


### Steps to reproduce
`nix build alacritty`


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/Users/username/nixpkgs`
```

cc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49693
