From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paxmark nodejs
Date: Thu, 10 Nov 2016 02:09:39 +0000
Message-ID: <20301.patch.a1665b678697@nixpkgs.nixlore.dev>
In-Reply-To: <20301@nixpkgs.nixlore.dev>
References: <20301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20301/commits/a1665b678697b8070d41b8c4b8b95f8b78c4da82
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index a45a95680b1c..b71f39ca420f 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -56,6 +56,7 @@ in
     '';
 
     postInstall = ''
+      paxmark m $out/bin/node
       PATH=$out/bin:$PATH patchShebangs $out
     '';
 
