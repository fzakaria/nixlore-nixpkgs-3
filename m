From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse-ldap3: doCheck = false
Date: Sat, 23 Dec 2017 13:05:15 +0000
Message-ID: <33008.patch.ca838e75944f@nixpkgs.nixlore.dev>
In-Reply-To: <33008@nixpkgs.nixlore.dev>
References: <33008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33008/commits/ca838e75944fcfab6e53b39f6c46c2827355ce46
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 99045570a718..0d80a0849d5a 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -13,6 +13,8 @@ let
     name = "matrix-synapse-ldap3-${version}";
     version = "0.1.2";
 
+    doCheck = false;
+
     src = fetchFromGitHub {
       owner = "matrix-org";
       repo = "matrix-synapse-ldap3";
