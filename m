From: "boogewooge" <boogewooge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Numerous games crashing on 19.09 exclusively
Date: Mon, 16 Dec 2019 17:37:29 +0000
Message-ID: <75776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75776
X-GitHub-Login: boogewooge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some games that were formerly working without issue on 19.03 are crashing on 19.09 on startup. The games I've tested include a non-steam game via wine (same wine version as the working one on 19.03) and some steam games both with and without proton including the following

non-steam via wine:
-MTG arena  --  crashlog here: https://hastebin.com/xehisacuni.log (l1 "Unhandled exception: divide by zero in 32-bit code")

steam:
-cuphead (proton/wine)  --  stdout here: https://hastebin.com/odipabeyug.log
-ruiner (proton/wine)   --  stdout here: https://hastebin.com/vefuhajixa.log
-total war: warhammer 2 (native, also crashes with proton though)  --  stdout here: https://hastebin.com/xihebanemu.log (l81 "Game crashed with signal SIGFPE(8): Floating-point exception, check your CPU meets minimum requirements.")

**To Reproduce**
Steps to reproduce the behavior:
-For MTG arena: to install: https://forums.mtgarena.com/forums/threads/58489, `wine msiexec /i on the provided *.msi file. On 19.09 both installing and launching an installed (which can be done on 19.03) client fails.
-For the rest: It's all in steam. I'm sure there are more games than the ones listed above one could test. All proton and some native ones I've tested, that all were and are working fine on 19.03, crash on 19.09.

**Expected behavior**
The games should launch and run as expected.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.89, NixOS, 19.09.1590.d85e435b7bd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(boogie): `""`
 - channels(root): `"nixos-19.09.1590.d85e435b7bd, nixos-unstable-20.03pre200231.7827d3f4497, nixos1609-16.09.1943.25f4906da6, nixos1903-19.03.173651.ca6b6595392, nixos1909-19.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam? wine? any of their deps?
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75776
