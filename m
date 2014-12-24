From: "Marcell Vazquez-Chanlatte" <mvc@linux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] setting namePrefix = "" in rawdog
Date: Wed, 24 Dec 2014 03:32:44 +0000
Message-ID: <5460.patch.8622b76dbffc@nixpkgs.nixlore.dev>
In-Reply-To: <5460@nixpkgs.nixlore.dev>
References: <5460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5460/commits/8622b76dbffc92403fb6dff1099558de821e15b3
X-GitHub-Login: mvcisback
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/feedreaders/rawdog/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/feedreaders/rawdog/default.nix b/pkgs/applications/networking/feedreaders/rawdog/default.nix
index 8861e5e95b5f..fc494c6aebc0 100644
--- a/pkgs/applications/networking/feedreaders/rawdog/default.nix
+++ b/pkgs/applications/networking/feedreaders/rawdog/default.nix
@@ -9,6 +9,8 @@ pythonPackages.buildPythonPackage rec {
   };
 
   propagatedBuildInputs = with pythonPackages; [ feedparser ];
+
+  namePrefix = "";
   
   meta = {
     homepage = "http://offog.org/code/rawdog/";
