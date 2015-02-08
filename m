From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] Fix go-assert
Date: Sun, 08 Feb 2015 19:21:23 +0000
Message-ID: <6237.patch.5e4f771a07f9@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/5e4f771a07f967703222a3fcf8c7a1803a77b85e
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 570388f0df30..cbeb6a9609b5 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -223,6 +223,7 @@ let self = _self // overrides; _self = with self; {
       repo = "assert";
       sha256 = "1lfrvqqmb09y6pcr76yjv4r84cshkd4s7fpmiy7268kfi2cvqnpc";
     };
+    propagatedBuildInputs = [ pretty ];
   };
 
   go-bencode = buildGoPackage rec {
@@ -633,6 +634,7 @@ let self = _self // overrides; _self = with self; {
       repo = "pretty";
       sha256 = "1m61y592qsnwsqn76v54mm6h2pcvh4wlzbzscc1ag645x0j33vvl";
     };
+    propagatedBuildInputs = [ kr.text ];
   };
 
   pty = buildGoPackage rec {
