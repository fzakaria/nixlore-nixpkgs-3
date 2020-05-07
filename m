From: "Drew Mullen" <drew@nebulaworks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix example for foldl
Date: Thu, 07 May 2020 13:07:14 +0000
Message-ID: <87186.patch.448d68c511d4@nixpkgs.nixlore.dev>
In-Reply-To: <87186@nixpkgs.nixlore.dev>
References: <87186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87186/commits/448d68c511d43cfc0f1580794daafb2ffb879ce6
X-GitHub-Login: drewmullen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/lists.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/lists.nix b/lib/lists.nix
index f9f30412770a..f424946c72cd 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -73,8 +73,8 @@ rec {
        lconcat [ "a" "b" "c" ]
        => "zabc"
        # different types
-       lstrange = foldl (str: int: str + toString (int + 1)) ""
-       strange [ 1 2 3 4 ]
+       lstrange = foldl (str: int: str + toString (int + 1)) "a"
+       lstrange [ 1 2 3 4 ]
        => "a2345"
   */
   foldl = op: nul: list:
