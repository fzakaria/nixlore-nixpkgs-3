From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DUB UnitTests broken on NixOS
Date: Sat, 29 Dec 2018 09:58:35 +0000
Message-ID: <53031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53031
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/890c6d407d3851bd22490b211895ce38cbf0c19a/pkgs/development/tools/build-managers/dub/default.nix#L56

[INFO]  Running /build/source/test/interactive-remove.sh...
[ERROR] /build/source/test/interactive-remove.sh:10 command failed
[ERROR] Script failure.

[INFO]  Running /build/source/test/timeout.sh...
[INFO]      Testing unconnectable registry
[INFO]      Testing non-responding registry
[INFO]      Testing too slow registry
[ERROR] /build/source/test/timeout.sh:33 command failed

[INFO]  Testing /build/source/test/subpackage-ref/...
builder for '/nix/store/gd1fmlyff2gbjmivx4rxdfynw95yh8v6-dubUnittests-1.10.0.drv' failed with exit code 1
cannot build derivation '/nix/store/ilmsrvcxfw9ldrwplcb12fpg230cj6m0-dub-1.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ilmsrvcxfw9ldrwplcb12fpg230cj6m0-dub-1.10.0.drv' failed

Workarounded by disabling DubUnittests locally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53031
