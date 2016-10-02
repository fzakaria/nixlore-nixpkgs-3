From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] udpt: enable pie hardening
Date: Sun, 02 Oct 2016 20:15:21 +0000
Message-ID: <19171.patch.f62188d8a69c@nixpkgs.nixlore.dev>
In-Reply-To: <19171@nixpkgs.nixlore.dev>
References: <19171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19171/commits/f62188d8a69c65139d367f772bed3a35fc79601c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suitable for a network facing daemon.
---
 pkgs/servers/udpt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/udpt/default.nix b/pkgs/servers/udpt/default.nix
index d864df1c7b75..2abb64ac9820 100644
--- a/pkgs/servers/udpt/default.nix
+++ b/pkgs/servers/udpt/default.nix
@@ -6,6 +6,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  hardeningEnable = [ "pie" ];
+
   src = fetchFromGitHub {
     owner = "naim94a";
     repo = "udpt";
