From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-mode: init at 20151026
Date: Wed, 28 Oct 2015 17:05:14 +0000
Message-ID: <10674.patch.a4f59f17b16e@nixpkgs.nixlore.dev>
In-Reply-To: <10674@nixpkgs.nixlore.dev>
References: <10674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10674/commits/a4f59f17b16eb6853d9b7c8d30bf4bc41ea20e40
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emacs-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index fc75417ec897..850cfc7e66eb 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -1390,6 +1390,22 @@ let self = _self // overrides;
     };
   };
 
+  rust-mode = melpaBuild rec {
+    pname = "rust-mode";
+    version = "20151026";
+
+    src = fetchFromGitHub {
+      owner = "rust-lang";
+      repo = pname;
+      rev = "1761a9c212cdbc46cab5377c0ce90f96e33b2fbb";
+      sha256 = "1wvjisi26lb4g5rjq80kq9jmf1r2m3isy47nwrnahfzxk886qfbq";
+      };
+    meta = {
+      description = "A major mode for editing rust code.";
+      license = asl20;
+    };
+  };
+
   s = melpaBuild rec {
     pname   = "s";
     version = "20140910";
