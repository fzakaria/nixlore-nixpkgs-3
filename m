From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rhash: run functional tests not consistency of source dist :)
Date: Mon, 04 Feb 2019 07:50:41 +0000
Message-ID: <55174.patch.994c3eaec888@nixpkgs.nixlore.dev>
In-Reply-To: <55174@nixpkgs.nixlore.dev>
References: <55174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55174/commits/994c3eaec888d1daa56053415de4bfead449e10e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rhash/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index b6df8517855f..5e622cf68f35 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  checkTarget = "test-full";
+
   installTargets = [ "install" "install-lib-shared" "install-lib-so-link" "install-lib-headers" ];
 
   meta = with stdenv.lib; {
