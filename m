From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-pytestcov: add missing dependencies
Date: Mon, 01 May 2017 22:15:04 +0000
Message-ID: <25414.patch.bf64f96e7f6c@nixpkgs.nixlore.dev>
In-Reply-To: <25414@nixpkgs.nixlore.dev>
References: <25414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25414/commits/bf64f96e7f6cd5eee8beb5281398fe8ec7ebdc9f
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ab8879d1c8b..98e540374152 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5509,7 +5509,8 @@ in {
       sha256 = "fa0a212283cdf52e2eecc24dd6459bb7687cc29adb60cb84258fab73be8dda0f";
     };
 
-   buildInputs = with self; [ covCore pytest virtualenv process-tests helper ];
+   propagatedBuildInputs = with self; [ pytest coverage ];
+   buildInputs = with self; [ covCore virtualenv process-tests helper ];
 
    doCheck = false;
    checkPhase = ''
