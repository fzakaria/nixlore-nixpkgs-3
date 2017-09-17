From: "01mf02" <01mf02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aspell returns an empty dictionary list
Date: Sun, 17 Sep 2017 10:49:20 +0000
Message-ID: <29492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29492
X-GitHub-Login: 01mf02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When requesting a list of available dictionaries from the aspell API, it searches for its dictionaries in the path where aspell was built, but not where the dictionaries actually are, thus always returning the empty list.
The API unfortunately also seems to ignore the ASPELL_CONF environment variable when building the list of available dictionaries (see #29429).
Note that it seems that the dictionaries are still found when requested explicitly. Therefore, I'm not sure whether this is not a bug in aspell. One workaround might be to build aspell with `dict-dir` being set to `/run/current-system/sw/lib/aspell`, but this might be a kind of hacky solution (and possibly only work with aspell-with-dicts?).

This also impacts programs that depend on aspell, such as enchant and Claws Mail.

### Steps to reproduce

* Put something like `(aspellWithDicts (ps : with ps; [ cs de en fr it ]))` into your `systemPackages` (in `configuration.nix`).
* Download and unpack [spell-test.tar.gz](https://github.com/NixOS/nixpkgs/files/1308989/spell-test.tar.gz).
* Run `nix-build` in the `spell-test` directory.
* Run `result/aspell-test` to see what happens when you use the default API -- no dictionaries should be found.
* Run `result/aspell-test fix` to see what happens when you set the right dictionary path (via the aspell API) before using the default API -- more than zero dictionaries should be found.

On my system, the output is:

~~~
[michi@nixos:~/spell-test]$ export | grep ASPELL_CONF
declare -x ASPELL_CONF="dict-dir /run/current-system/sw/lib/aspell"

[michi@nixos:~/spell-test]$ result/aspell-test 
dict-dir = /nix/store/qhb8mq3cl1r6w5pvsr8p9zawkwl538bn-aspell-0.60.6.1/lib/aspell
Dicts: 0

[michi@nixos:~/spell-test]$ result/aspell-test fix
Fixing dict-dir ...
dict-dir = /run/current-system/sw/lib/aspell
Dicts: 54
~~~

## Technical details

System: NixOS: 17.09beta647.20e1833914 (Hummingbird)
Nix version: 1.11.14
Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29492
