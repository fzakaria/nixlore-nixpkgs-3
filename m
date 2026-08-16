From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lib.options: document default/examples and $defs keying in optionToDoc
Date: Sun, 16 Aug 2026 16:11:00 +0000
Message-ID: <553364.patch.5f30d6b80366@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/5f30d6b803663b3f325efeb7385ef28025f8ee29
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161100.xHShKID1NysVmLSzpb360TbUQDcMseTB44z7MAVoDB4@z>

---
 lib/options.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 5aa06f5bbd91..91c7cadf2529 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -920,6 +920,15 @@ rec {
     Generate a JSON Schema (Draft 2020-12) attribute set from evaluated module options
     using static option declarations (`getSubOptions`).
 
+    `default` and `examples` only include JSON-serializable values so consumers can rely
+    on them matching the declared `type` (taking the stricter reading of Draft 2020-12's
+    `SHOULD`/`RECOMMENDED`). Non-JSON values, `literalExpression`, and `literalMD` remain
+    in `x-defaultText`/`x-example`.
+
+    Recursive types are placed in `$defs` keyed by `type.description` so shared types like
+    `lib.types.json` share one entry; distinct recursive types with the same description
+    can collide.
+
     # Inputs
 
     `mode` (optional, default `"input"`)
