From: "Andraz Brodnik" <brodul@brodul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add transmisson_gtk to all-packages.
Date: Fri, 04 Oct 2013 17:21:20 +0000
Message-ID: <1042.patch.50f3a98ed859@nixpkgs.nixlore.dev>
In-Reply-To: <1042@nixpkgs.nixlore.dev>
References: <1042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1042/commits/50f3a98ed859913af78d99fb824745bc451598e1
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we can not compile transmission with gtk support due dependency
issues. I think there should be a name for the last working gtk version so
I created a new transmission_gtk which should link to the last working transmission
with gtk support.
---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15a6161e8fa3..8e0cc76dc181 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7882,6 +7882,12 @@ let
 
   # This builds the gtk client
   transmission_260 = callPackage ../applications/networking/p2p/transmission/2.60.nix { };
+  # It needs gtk3+ version  >= 3.4.0
+  # transmission_gtk = callPackage ../applications/networking/p2p/transmission { 
+  #  enableGtk = true;
+  # };
+
+  transmission_gtk = callPackage ../applications/networking/p2p/transmission/2.60.nix { };
 
   transmission = callPackage ../applications/networking/p2p/transmission { };
 
