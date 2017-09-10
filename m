From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix broken, possibly due to multiple outputs
Date: Sun, 10 Sep 2017 22:53:40 +0000
Message-ID: <29222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29222
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p 'with import <nixpkgs> {}; (pkgs.haskellPackages.callCabal2nix "cabal2nix" ./. {}).env'
[lots of output...]
patching script interpreter paths in /nix/store/27f8zi9xniyf3hkzvqzb78f0i2zzz39h-jailbreak-cabal-1.3.2-libexec
stripping (with flags -S) in /nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2/lib
patching script interpreter paths in /nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2
patching script interpreter paths in /nix/store/r39c10ykdr978ysfrdkj5a810ffc6r8r-jailbreak-cabal-1.3.2-doc
patching script interpreter paths in /nix/store/zzr19qx7igch8ms3xrvvng5ksnpfqvh1-jailbreak-cabal-1.3.2-etc
cycle detected in the references of ‘/nix/store/8bjxnl81lqqn2x6da6dzak8dm4plyh2a-jailbreak-cabal-1.3.2’
cannot build derivation ‘/nix/store/q33x6c328p9k9qm6pblh5psj5f5ygvbm-ChasingBottoms-1.3.1.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2xahv8x1kq11v41qa12xq3qay5kll3ha-lifted-base-0.2.3.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xxdvswshnynj9v5nyvzaslagbs3fgs55-parsec-3.1.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0jyf0arlbqvyw9flr199vb1crglwcwh0-uuid-types-1.0.3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/ksrbrqs2x4x0mc0ics3xvdxwhkyrz18z-aeson-1.1.2.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sw7rmyqxhbcnlabng5nphfrccl334753-aeson-qq-0.8.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gicxy197qigvmhzw32hny7klycrr47i8-conduit-1.2.11.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/8vwsk7mncynqrkwqh0y2kkylslh3q0z5-regex-tdfa-1.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/g0cvcc3r87kzlncc3k10fcrbqgbvf9vw-resourcet-1.1.9.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vqdqvqbm0ls240d8qch767k91xlldx2v-unordered-containers-0.2.8.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fy495s16kykm8ayadmz441lzwj036wz0-cabal2nix-2.5.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/l3snm9x7230c79zird3fyb1dal0vx154-cabal2nix-cabal2nix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/l3snm9x7230c79zird3fyb1dal0vx154-cabal2nix-cabal2nix.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29222
