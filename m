From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: Add composeExtensions for composing extension functions
Date: Fri, 07 Apr 2017 18:05:13 +0000
Message-ID: <24716.patch.0a15af2ed170@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716/commits/0a15af2ed170b30636a264b6b535a9327effddc5
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index 40499b2b5092..acbd687dd98f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -80,6 +80,15 @@ rec {
   # argument, but it's nice this way if several uses of `extends` are cascaded.
   extends = f: rattrs: self: let super = rattrs self; in super // f self super;
 
+  # Compose two extending functions of the type expected by 'extends'
+  # into one where changes made in the first are available in the
+  # 'super' of the second
+  composeExtensions =
+    f: g: self: super:
+      let fApplied = f self super;
+          super' = super // fApplied;
+      in fApplied // g self super';
+
   # Create an overridable, recursive attribute set. For example:
   #
   #     nix-repl> obj = makeExtensible (self: { })
