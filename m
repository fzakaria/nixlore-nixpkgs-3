From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: couchdb: build fails with erlang issue
Date: Sun, 11 Mar 2018 19:23:11 +0000
Message-ID: <36823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36823
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Build fails.  See [hydra output for full details](https://hydra.nixos.org/build/70844257/nixlog/1), but the short-and-sweet is:

```
checking Erlang version compatibility... detected Erlang version: 8.3.5...compatible
init terminating in do_boot ()

Crash dump is being written to: erl_crash.dump...done
init terminating in do_boot ()

Crash dump is being written to: erl_crash.dump...done
configure: error: Could not find the Erlang crypto library.

Has Erlang been compiled with OpenSSL support?
builder for '/nix/store/yad8msfx5fm4qclqp4sq5cp0al3kp109-couchdb-1.7.1.drv' failed with exit code 1
```

I did a bisect to address the culprit CL.  It identified eb0368554661385ae470e245e50bd0bc10693bf0, upgrading `gtk-doc`.  I was initially skeptical that that could be the issue---I mean, `gtk-doc`?---but if I revert that one change, and then rebuild 1) it does rebuild erlang, and 2) the couchdb build does, in fact, succeed.

So somehow that `gtk-doc` change seems to be provoking erlang to be rebuilt, but then it isn't rebuilding correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36823
