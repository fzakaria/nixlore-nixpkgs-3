From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Clang link time optimization for darwin
Date: Sun, 08 Jan 2017 09:49:58 +0000
Message-ID: <19312.c271140954@nixpkgs.nixlore.dev>
In-Reply-To: <19312@nixpkgs.nixlore.dev>
References: <19312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19312#issuecomment-271140954
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stdenvBootstrapTools.x86_64-darwin.test` fails with this change.

http://hydra.nixos.org/eval/1320568?compare=trunk

```
dyld: Library not loaded: @rpath/libLTO.dylib
  Referenced from: /nix/store/c2rh6b2f28d0r4kvsfpc8sbi6b80wgm0-bootstrap-tools/bin/ld
  Reason: image not found
/nix/store/zj9i54l7cyz676y5h4fds10ngwipf3r0-unpack-bootstrap-tools.sh: line 45: 54128 Trace/BPT trap: 5       ld -macosx_version_min 10.7 -arch x86_64 -dylib -o $out/lib/libSystem.B.dylib -compatibility_version 1.0 -current_version 1226.10.1 -reexport_library $out/lib/system/libsystem_c.dylib -reexport_library $out/lib/system/libsystem_kernel.dylib $args
builder for ‘/nix/store/w8g3w6v3m4599xafa0z5vjv54bkiz66g-bootstrap-tools.drv’ failed with exit code 133
```
