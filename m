From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwb segfaults
Date: Sat, 23 May 2015 03:08:46 +0000
Message-ID: <7952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7952
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With latest master:
```
[shana@lenalee:~]$ dwb
Adblock warning: Adblock option '/$script' isn't supported
Adblock warning: Rule /^https?://[^/]+/[a-z0-9]{15,}$/$script will be ignored
Adblock warning: Adblock option 'media' isn't supported
Adblock warning: Rule ||oboom.com/assets/raw/$media,domain=oboom.com will be ignored
Adblock warning: Adblock option '%&'()*+' isn't supported
Adblock warning: Rule /http://[a-zA-Z0-9]+\.[a-z]+\/.*(?:[!"#$%&'()*+,:;<=>?@/\^_`{|}~-]).*[a-zA-Z0-9]+/$script,third-party,domain=keezmovies.com|pornhub.com|redtube.com|tube8.com|tube8.es|tube8.fr|youporn.com will be ignored
DWB EXTENSION: extension adblock_subscriptions: Successfully loaded and initialized.
DWB EXTENSION ERROR: extension userscripts: No scripts found, place scripts in $XDG_CONFIG_HOME/.config/dwb/greasemonkey
STACK: [userscriptsStart] [parseScripts] [init] [value] [anonymous]
DWB EXTENSION ERROR: extension userscripts: Initialization failed.
STACK: [value] [value] [anonymous]
DWB EXTENSION: extension perdomainsettings: Successfully loaded and initialized.
Received SIGSEGV, trying to clean up.

Last 15 stack frames: 

 15: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x4142d3]
 14: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x430baf]
 13: /nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/lib/libc.so.6(+0x33460) [0x7fe57b42d460]
 12: /nix/store/gzc6lpi4v9iwj3z5jznrwnmj77ws8p9j-glib-2.44.0/lib/libgobject-2.0.so.0(g_type_check_instance_cast+0x20) [0x7fe57d18ecf0]
 11: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x42e59f]
 10: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x42e7e8]
  9: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x423d6c]
  8: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x425419]
  7: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x427da1]
  6: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x428384]
  5: /nix/store/gzc6lpi4v9iwj3z5jznrwnmj77ws8p9j-glib-2.44.0/lib/libgio-2.0.so.0(g_application_run+0x12c) [0x7fe57d455c2c]
  4: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x4286d4]
  3: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x41437f]
  2: /nix/store/c2zjp7bqmp5wvpkrpl7p7sfhxbdyfryy-glibc-2.21/lib/libc.so.6(__libc_start_main+0xf5) [0x7fe57b41a995]
  1: /nix/store/j2amdl0rs7mbin74dda1z3zk3v8kj6bi-dwb-2014-12-15/bin/.dwb-wrapped() [0x4143e9]
Segmentation fault

```
cc @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7952
