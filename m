From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flow crashes on OS X
Date: Wed, 08 Jun 2016 07:51:15 +0000
Message-ID: <16060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16060
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The flow type checker does not run on OS X.

```
$ flow server
[2016-06-08 09:49:02] Initializing Server (This might take some time)
[2016-06-08 09:49:02] executable=/nix/store/vc9wczr2pvaj27420mj8snpigka3hr6j-flow-0.22.1/bin/flow
[2016-06-08 09:49:02] version=0.22.1
[2016-06-08 09:49:02] Parsing
[2016-06-08 09:49:02] Building package heap
[2016-06-08 09:49:02] Running local inference
[2016-06-08 09:49:02] Re-resolving directly dependent files
[2016-06-08 09:49:02] Calculating dependencies
[2016-06-08 09:49:02] Merging
[2016-06-08 09:49:02] Done
[2016-06-08 09:49:02] Server is READY
[2016-06-08 09:49:02] Took 0.631879 seconds to initialize.
Fatal error: exception End_of_file
```

I tried upgrading to a newer version. `0.24.2` successfully built, but showed the same behaviour. More recent versions would not build at all.
### Steps to reproduce
1. `nix-env -i flow`
2. `mkdir tmp && cd tmp`
3. `flow init`
4. `touch foo.js`
5. `flow server`
## Technical details
- System: OS X 10.11.5
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16060
