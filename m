From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] Remove useless override function call on dwarf-fortress.
Date: Sat, 02 Apr 2016 16:44:40 +0000
Message-ID: <14398.patch.55ba09cc89c2@nixpkgs.nixlore.dev>
In-Reply-To: <14398@nixpkgs.nixlore.dev>
References: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398/commits/55ba09cc89c2f0e7bf1e447c4e3e3eb9facc15dd
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 855b7d43a49a..6965239eb1ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14630,7 +14630,7 @@ in
 
   dwarf-fortress-packages = recurseIntoAttrs (callPackage ../games/dwarf-fortress { });
 
-  dwarf-fortress = self.dwarf-fortress-packages.dwarf-fortress.override { };
+  dwarf-fortress = self.dwarf-fortress-packages.dwarf-fortress;
 
   dwarf-therapist = self.dwarf-fortress-packages.dwarf-therapist;
 
