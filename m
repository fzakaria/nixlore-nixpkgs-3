From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] lib.options: document non-JSON type fallback in optionToDoc
Date: Sun, 16 Aug 2026 16:11:01 +0000
Message-ID: <553364.patch.5d2434f442f9@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/5d2434f442f9999511d7f901ca74e5cfd55491fe
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816161101.zqcZlrpIY-Nj4ZxmTEv_v6j7PqhRw6maSNRU5-wb5aI@z>

---
 lib/options.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 91c7cadf2529..bfb5e1ee6d5c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -929,6 +929,9 @@ rec {
     `lib.types.json` share one entry; distinct recursive types with the same description
     can collide.
 
+    Non-JSON Nix types (`lines`, `path`, `package`) map to `string` as a best-effort
+    fallback (`functionTo` is left unconstrained `{}`).
+
     # Inputs
 
     `mode` (optional, default `"input"`)
