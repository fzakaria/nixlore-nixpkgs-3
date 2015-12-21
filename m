From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python tunigo: add missing test dependencies
Date: Mon, 21 Dec 2015 08:22:27 +0000
Message-ID: <11857.patch.4d2d2c6a6e1e@nixpkgs.nixlore.dev>
In-Reply-To: <11857@nixpkgs.nixlore.dev>
References: <11857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11857/commits/4d2d2c6a6e1e3a4d2247839b3690094cb94a292a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d1815f22a34..c61bf05d103f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20924,6 +20924,8 @@ in modules // {
       sha256 = "02ili37dbs5mk5f6v3fmi1sji39ymc4zyq44x0abxzr88nc8nh97";
     };
 
+    buildInputs = with self; [ mock nose ];
+
     meta = {
       description = "Python API for the browse feature of Spotify";
       homepage = https://github.com/trygveaa/python-tunigo;
