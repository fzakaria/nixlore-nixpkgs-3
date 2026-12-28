From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.trailbase: fix build
Date: Mon, 28 Dec 2026 17:10:05 +0000
Message-ID: <608578.c8158035781@nixpkgs.nixlore.dev>
In-Reply-To: <608578@nixpkgs.nixlore.dev>
References: <608578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608578#issuecomment-8158035781
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#608578](https://github.com/NixOS/nixpkgs/pull/608578)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/52341977808/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 115ef020f42ed6b8b55ee317ee6f5144700d5aeb → 115ef020f42ed6b8b55ee317ee6f5144700d5aeb\* (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 115ef020f42ed6b8b55ee317ee6f5144700d5aeb --head 115ef020f42ed6b8b55ee317ee6f5144700d5aeb --patch /dev/stdin <<'PATCH'
diff --git a/nixos/tests/trailbase/api.py b/nixos/tests/trailbase/api.py
index 39d1adfd907d1165c538b7e3b6aaa1b30655afba..366cd14927868f3bad2b68f9a0aa9b798c107b06 100644
--- a/nixos/tests/trailbase/api.py
+++ b/nixos/tests/trailbase/api.py
@@ -33,7 +33,11 @@ def setup(password):
     assert client.tokens() is None
 
     client = connect(password)
-    client.fetch("api/_admin/query", method="POST", data={"query": NOTES_SQL})
+    client.fetch(
+        "api/_admin/query",
+        method="POST",
+        data={"query": NOTES_SQL, "allow_schema_alteration": True},
+    )
     with Path("/var/lib/trailbase/config.textproto").open("a") as cfg:
         cfg.write(RECORD_API)
 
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
