From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: twelf build broken
Date: Sun, 12 Jul 2015 07:21:57 +0000
Message-ID: <8761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8761
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run twelf in current master fails with:

```
$ nix-shell -p twelf --command twelf-server
/nix/store/ggmpcig6pjk0462ax2p0s3hcw35aayyx-smlnj-110.78/bin/sml: Fatal error -- unable to open heap image "/nix/store/8cgz8lcx38sly2na7695c4lp0prvn611-twelf-1.7.1//bin/.heap/twelf-server"
```

Apparently this is due to a [compiler bug that is ignored during the twelf build](http://hydra.nixos.org/build/22498097/log#line-6984).

Looking through the hydra build logs, this seems to be a regression with the update of smlnj from 110.76 to 110.78.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8761
