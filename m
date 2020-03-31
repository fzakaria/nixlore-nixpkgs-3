From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lit: passthru python interpreter
Date: Tue, 31 Mar 2020 04:47:24 +0000
Message-ID: <83844.patch.fe1929affe34@nixpkgs.nixlore.dev>
In-Reply-To: <83844@nixpkgs.nixlore.dev>
References: <83844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83844/commits/fe1929affe341f695c1e0700a424f59def0cf387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/lit/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
index 63fce70a3830..1e511cc0f0b0 100644
--- a/pkgs/development/tools/misc/lit/default.nix
+++ b/pkgs/development/tools/misc/lit/default.nix
@@ -9,6 +9,10 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "0vkqv0ijjkfg70j26cxqz75bpn2p78all5j5cw2gfcrn4c5aldf0";
   };
 
+  passthru = {
+    python = python3;
+  };
+
   # Non-standard test suite. Needs custom checkPhase.
   doCheck = false;
 
