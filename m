From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper doesn't process @option files
Date: Wed, 19 Oct 2016 12:02:36 +0000
Message-ID: <19680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19680
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gcc accepts command line options to be passed as files, with the `gcc @option-file` syntax. The custom flag processing in our wrappers, however, doesn't recognize option files, thus can skip over flags that it would need to process.
This came up during chromium's transition from GYP to GN, as the latter utilizes `@option` files.

cc @aszlig @shlevy 
### Steps to reproduce

specify a `-l` .so library flag within an `@options` file, and watch ld not putting it on `rpath`
### WIP fix

I've attempted to fix this here https://github.com/bendlas/nixpkgs/commit/5718be35136f4c0d9021c407bb43ac2614cc59e3

but it's a pretty heavy rebuild, also bootstrap-cc-wrapper fails to build for some reason, so I'd like to get some feedback.
## Technical details
- System: 17.03-pre-eafa13369ffc19f5 (Gorilla)
- Nix version: 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19680
