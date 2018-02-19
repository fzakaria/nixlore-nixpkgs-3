From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm crashes on master
Date: Mon, 19 Feb 2018 00:34:17 +0000
Message-ID: <35158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35158
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

More details hopefully coming soon, but for past day or so (?) latest Nixpkgs master crashes when launching sddm due to a segfault in QQmlThread (eep, can' seem to find that in logs currently).

Latest sddm test on Hydra seems okay, but it hasn't evaluated for a while due to `Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS` apparently.

Trying the test locally to see how that goes...

I've been using 596a03e0023 which doesn't exhibit this problem, but I have not bisected it or tried to narrow it down yet.

### Steps to reproduce

For me, it's the following but I'm working to make this more reproducible... :

* Build against latest NixOS with sddm enabled
* sddm never launches, "dmesg" contains message saying something about QQmlThread or so


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.3, NixOS, 18.03.git.596a03e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0dtz5967_a2f5c12`
 - channels(will): `"allvm, nixos-1609-16.09.1943.25f4906da6, unstable-18.03pre127921.9b25b9347d9"`
 - channels(root): `"nixos-18.03pre127921.9b25b9347d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35158
