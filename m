From: "pe@pijul.org" <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/48] Explain argument forwarding
Date: Thu, 02 Nov 2017 20:08:35 +0000
Message-ID: <31150.patch.1cd1fcad0f54@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150/commits/1cd1fcad0f544674804669c4af4cfedb5faa2ed9
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/rust.md | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
index fed279a6544a..90886be267a6 100644
--- a/doc/languages-frameworks/rust.md
+++ b/doc/languages-frameworks/rust.md
@@ -200,6 +200,21 @@ rec {
 }
 ```
 
+Another situation is when we want to override a nested
+dependency. This actually works in the exact same way, since the
+`crateOverrides` parameter is forwarded to the crate's
+dependencies. For instance, to override the build inputs for crate
+`libc` in the example above, where `libc` is a dependency of the main
+crate, we could do:
+
+```
+(import helo.nix).helo_0_1_0.override {
+    crateOverrides = defaultCrateOverrides // {
+      libc = attrs: { buildInputs = []; };
+    };
+  };
+}
+```
 
 Three more parameters can be overridden:
 
