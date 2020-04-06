From: "Robin B" <robin@broda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] acme.sh: add bind.dnsutils to PATH
Date: Mon, 06 Apr 2020 00:46:55 +0000
Message-ID: <84412.patch.1d34740e0ade@nixpkgs.nixlore.dev>
In-Reply-To: <84412@nixpkgs.nixlore.dev>
References: <84412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84412/commits/1d34740e0ade2a645a4e37f43537dd510820b9a9
X-GitHub-Login: coderobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for nsupdate
---
 pkgs/tools/admin/acme.sh/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
index 25a92f1117bb..84936cdb1d5c 100644
--- a/pkgs/tools/admin/acme.sh/default.nix
+++ b/pkgs/tools/admin/acme.sh/default.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation rec {
           socat
           openssl
           curl
+          bind.dnsutils
           (if stdenv.isLinux then iproute else unixtools.netstat)
         ]
       }"
