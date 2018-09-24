From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bitcoin: disable tests based on doCheck, per reviewer feedback
Date: Mon, 24 Sep 2018 03:07:31 +0000
Message-ID: <47258.patch.8d83441a4c37@nixpkgs.nixlore.dev>
In-Reply-To: <47258@nixpkgs.nixlore.dev>
References: <47258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47258/commits/8d83441a4c37199548c00ae8abd73092c6e46bd6
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
---
 pkgs/applications/altcoins/bitcoin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/altcoins/bitcoin.nix b/pkgs/applications/altcoins/bitcoin.nix
index 38ce46163be6..dc463f386582 100644
--- a/pkgs/applications/altcoins/bitcoin.nix
+++ b/pkgs/applications/altcoins/bitcoin.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec{
 
   configureFlags = [ "--with-boost-libdir=${boost.out}/lib"
                      "--disable-bench"
+                   ] ++ optionals (!doCheck) [
                      "--disable-tests"
                      "--disable-gui-tests"
                    ]
