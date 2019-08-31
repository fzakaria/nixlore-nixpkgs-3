From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mhonarc: add top-level path to perlPackages.MHonArc
Date: Sat, 31 Aug 2019 22:29:18 +0000
Message-ID: <67854.patch.9268e5de6bbd@nixpkgs.nixlore.dev>
In-Reply-To: <67854@nixpkgs.nixlore.dev>
References: <67854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67854/commits/9268e5de6bbd640ce75e0031115f652012bd4f5c
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since MHonArc is a program, not a library, it makes sense to expose it
on the top level, in lowercase, like other programs.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ccdb4e25cd95..42cd01966569 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4332,6 +4332,8 @@ in
 
   memtester = callPackage ../tools/system/memtester { };
 
+  mhonarc = perlPackages.MHonArc;
+
   minergate = callPackage ../applications/misc/minergate { };
 
   minergate-cli = callPackage ../applications/misc/minergate-cli { };
