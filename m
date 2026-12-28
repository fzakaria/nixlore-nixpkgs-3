From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nominatim: fix build
Date: Mon, 28 Dec 2026 11:27:27 +0000
Message-ID: <608419.c8148718276@nixpkgs.nixlore.dev>
In-Reply-To: <608419@nixpkgs.nixlore.dev>
References: <608419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608419#issuecomment-8148718276
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608419](https://github.com/NixOS/nixpkgs/pull/608419)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52283604467/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f9eb1c1ac6aa588d61ccaaa5cbc9797c66b4ce13 → f9eb1c1ac6aa588d61ccaaa5cbc9797c66b4ce13\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base f9eb1c1ac6aa588d61ccaaa5cbc9797c66b4ce13 --head f9eb1c1ac6aa588d61ccaaa5cbc9797c66b4ce13 --patch /dev/stdin <<'PATCH'
diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
index 4294d04fe880ef8955ebd952f005088a3391be08..f0fa8b843f9b5ccbf2b11c3512c9921f8ff79ac8 100644
--- a/nixos/tests/nominatim.nix
+++ b/nixos/tests/nominatim.nix
@@ -115,6 +115,8 @@ in
     # Test nominatim host
     nominatim.start()
     nominatim.wait_for_unit("nominatim.service")
+    nominatim.wait_for_unit("nginx.service")
+    nominatim.wait_for_open_port(80)
 
     # Import OSM data
     nominatim.succeed("""
@@ -147,6 +149,8 @@ in
     # Test api host
     api.start()
     api.wait_for_unit("nominatim.service")
+    api.wait_for_unit("nginx.service")
+    api.wait_for_open_port(80)
 
     # Test web API
     api.succeed("""
PATCH
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

No changes.

---

---
### `x86_64-linux`

No changes.
