From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchunpack: add fetchzip alias
Date: Wed, 22 Aug 2018 20:23:07 +0000
Message-ID: <45480.patch.cca8fc30d858@nixpkgs.nixlore.dev>
In-Reply-To: <45480@nixpkgs.nixlore.dev>
References: <45480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45480/commits/cca8fc30d85852101b64ccefdded3c6f8fa421f8
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not very clear from it's name that fetchzip unpacks the archive or
that it works for other archive types like tarballs.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30d6647aa28e..b2311b69fc2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -228,6 +228,7 @@ with pkgs;
   fetchurlBoot = stdenv.fetchurlBoot;
 
   fetchzip = callPackage ../build-support/fetchzip { };
+  fetchunpack = fetchzip;  # alternative name, fetchzip can unpack more than just zip files
 
   fetchCrate = callPackage ../build-support/rust/fetchcrate.nix { };
 
