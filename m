From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] errbot: fix darwin tests
Date: Mon, 16 Dec 2019 20:23:37 +0000
Message-ID: <75791.patch.9a65d6d3d101@nixpkgs.nixlore.dev>
In-Reply-To: <75791@nixpkgs.nixlore.dev>
References: <75791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75791/commits/9a65d6d3d101f679eb4d5a563dae7db2ddc5e5aa
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/errbot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
index 402017e129d6..7ab357c45256 100644
--- a/pkgs/applications/networking/errbot/default.nix
+++ b/pkgs/applications/networking/errbot/default.nix
@@ -37,6 +37,7 @@ py.pkgs.buildPythonApplication rec {
     sleekxmpp pyasn1 pyasn1-modules hypchat
   ];
 
+  __darwinAllowLocalNetworking = true;
   checkInputs = with py.pkgs; [ mock pytest ];
   # avoid tests that do network calls
   checkPhase = ''
