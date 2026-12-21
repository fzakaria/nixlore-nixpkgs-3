From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] linux/kernel: check zero and empty values against kernel config overrides
Date: Mon, 21 Dec 2026 23:11:48 +0000
Message-ID: <605757.patch.44beb1c94666@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/44beb1c94666881f59dcebf4393fd78351dedc3b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/generate-config.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/generate-config.py b/pkgs/os-specific/linux/kernel/generate-config.py
index ee554b8e9349..f6227079d845 100644
--- a/pkgs/os-specific/linux/kernel/generate-config.py
+++ b/pkgs/os-specific/linux/kernel/generate-config.py
@@ -123,9 +123,9 @@ def check(config, settings, ignore_errors):
         got = actual.get(name)
         if got is None:
             message = f"unused option: {name}"
-        elif got not in ("", "0") and got != wanted:
+        elif got != wanted:
             message = (
-                f"option not set correctly: {name} (wanted '{wanted}', got '{got}')"
+                f"option not set correctly: {name} (wanted {wanted!r}, got {got!r})"
             )
         else:
             continue
