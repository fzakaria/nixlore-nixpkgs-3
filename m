From: "danbst" <abcz2.uprola@gmail.conf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-qscintilla: unbreak
Date: Sat, 10 Sep 2016 03:41:38 +0000
Message-ID: <18478.patch.94378ba5f2c0@nixpkgs.nixlore.dev>
In-Reply-To: <18478@nixpkgs.nixlore.dev>
References: <18478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18478/commits/94378ba5f2c0877cd1f9048196e4d5246f7556db
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this unbreaks tortoisehg too. Fix stolen from
https://github.com/NixOS/nixpkgs/commit/7fd851f613bda4c98d1e8e5e410302abc718114b
---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 350843e3df79..bcff3a8bb072 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20713,6 +20713,7 @@ in modules // {
       preConfigure = ''
         mkdir -p $out
         lndir ${self.pyqt4} $out
+        rm -rf "$out/nix-support"
         cd Python
         ${python.executable} ./configure-old.py \
             --destdir $out/lib/${python.libPrefix}/site-packages/PyQt4 \
