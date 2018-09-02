From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/74] texlive: add IPFS URL for package source snapshot
Date: Sun, 02 Sep 2018 10:16:58 +0000
Message-ID: <45941.patch.20d88c1a4bbd@nixpkgs.nixlore.dev>
In-Reply-To: <45941@nixpkgs.nixlore.dev>
References: <45941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45941/commits/20d88c1a4bbda5c46e227b5777f86df66c775624
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 755640e1a7b6..4904a60822a0 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -112,11 +112,12 @@ let
         # TODO: remove when there is a reliable long-term solution
         https://cat3.de/texlive-2018/tlnet/archive
 
-        # TODO: Add another snapshot mirror
-
-        # TODO: Add IPFS storage or host snapshot elsewhere,
+        # TODO: Add second, faster and more reliable snapshot mirror,
         # maybe on one of our project's servers
 
+        # IPFS seeded by the mirror above - this may be quite slow
+        https://ipfs.io/ipfs/QmT4Z67wXin1Z9DhvqwSSkSZSuu8hT6LgDyMu6CBm9Tb7t/tlnet/archive
+
         # The canonical source moves quickly and will be broken almost immediately
         http://mirror.ctan.org/tex-archive/systems/texlive/tlnet/archive
 
