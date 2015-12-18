From: "sindikat" <sindikat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tome4 doesn't render screen
Date: Fri, 18 Dec 2015 17:56:11 +0000
Message-ID: <11815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11815
X-GitHub-Login: sindikat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I install `tome4` (roguelike game, http://te4.org) and run it, and while the program runs and the sound is heard, there is no game screen. The first few lines of a debug messages are:

```
WebCore config: library(/nix/store/wfzy42pifghrpr7wdpsgg7mjh8qc7ryj-tome4-1.3.1/opt/tome4/libte4-web.so) spawn(/nix/store/wfzy42pifghrpr7wdpsgg7mjh8qc7ryj-tome4-1.3.1/opt/tome4/cef3spawn)
Loading WebCore: Failed loading /nix/store/wfzy42pifghrpr7wdpsgg7mjh8qc7ryj-tome4-1.3.1/opt/tome4/libte4-web.so: /nix/store/wfzy42pifghrpr7wdpsgg7mjh8qc7ryj-tome4-1.3.1/opt/tome4/libte4-web.so: cannot open shared object file: No such file o
[CPU] Detected 4 CPUs
OpenAL device available: OpenAL Soft (default OpenAL Soft)
Available video driver: x11
Available video driver: dummy
NO SELFEXE: bootstrapping from CWD
```

I can provide more trace. Can it be package's fault, because there's no file `libte4-web.so` present, because of underspecified dependencies? Or Nix has nothing to do with it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11815
