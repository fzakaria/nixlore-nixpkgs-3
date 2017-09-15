From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spamassassin: sa-learn command does not work
Date: Fri, 15 Sep 2017 09:50:29 +0000
Message-ID: <29414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29414
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our new spamassassin module refuses to start if `/etc/spamassassin` exists, asserting that "this abstraction requires no centralized config at all". Unfortunately, some spamassassin tools *don't* work without knowing the location of their site-wide config file. `sa-lean` is an example for a command that fails:

~~~
$ sa-learn --spam --mbox /tmp/spam
config: could not find site rules directory
Learned tokens from 0 message(s) (0 message(s) examined)
~~~

The same commands works fine after adding `--siteconfigpath=/nix/store/1hswfm4gl87r99bfhz6hpn08jhy7vby0-spamd-env`, where that path comes from `/etc/systemd/system/spamd.service`.

To fix this issue, the systemd module should create a symlink from `/etc/spamassassin` to it's generated spamd-env. Alternatively, the module could install wrapped versions those spamassassin commands that need `--siteconfigpath` added.

Ping: @qknight

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29414
