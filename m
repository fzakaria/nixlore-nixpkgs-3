From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bitcoin: parallel build, please! :)
Date: Mon, 24 Sep 2018 03:07:30 +0000
Message-ID: <47258.patch.b322a8bd3b58@nixpkgs.nixlore.dev>
In-Reply-To: <47258@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258/commits/b322a8bd3b58b5644aae6fe0a9ab0fb1c66e996a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dba5534b06c7dffe97ce644b0a5790aca8527a2e)
---
 pkgs/applications/altcoins/bitcoin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index fbc22935d8c0..38ce46163be6 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation rec{
   # find or load the Qt platform plugin "minimal""
   doCheck = false;
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "Peer-to-peer electronic cash system";
     longDescription= ''
