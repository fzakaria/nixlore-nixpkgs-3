From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] khal: also install khal.desktop
Date: Mon, 19 Aug 2019 19:03:11 +0000
Message-ID: <66962.patch.a38c5118d447@nixpkgs.nixlore.dev>
In-Reply-To: <66962@nixpkgs.nixlore.dev>
References: <66962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66962/commits/a38c5118d44785fd75a7c5c2ec7c2a35760d48a6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/khal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
index 455a48089109..06ad4e00b1fe 100644
--- a/pkgs/applications/misc/khal/default.nix
+++ b/pkgs/applications/misc/khal/default.nix
@@ -36,6 +36,9 @@ with python3.pkgs; buildPythonApplication rec {
     # man page
     make -C doc man
     install -Dm755 doc/build/man/khal.1 -t $out/share/man/man1
+
+    # desktop
+    install -Dm755 misc/khal.desktop -t $out/share/applications
   '';
 
   doCheck = !stdenv.isAarch64;
