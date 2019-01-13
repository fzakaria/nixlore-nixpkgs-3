From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fetchArchive: add docs
Date: Sun, 13 Jan 2019 15:33:02 +0000
Message-ID: <53879.patch.9e5632a6eb07@nixpkgs.nixlore.dev>
In-Reply-To: <53879@nixpkgs.nixlore.dev>
References: <53879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53879/commits/9e5632a6eb076eb32c74d5f65eff33a315c9b0b2
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 868f331fa5b8..545c07003172 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -217,6 +217,36 @@ in
 
   mht2htm = callPackage ../tools/misc/mht2htm { };
 
+  /* Fetches and unpacks an archive using one of tools specified in `inputs`.
+
+     Hash is computed from archive contents, instead of archive itself. This 
+     means that archive metadata and compression algorithm do not matter as
+     long as archive contents stay the same.
+
+     All `inputs` should have a `setupHook` that appends to `unpackCmdHooks`.
+     For example, see `pkgs/tools/archivers/unzip/setup-hook.sh`.
+
+     Takes an SRI hash, available in Nix 2.2: https://git.io/fhnKx
+
+     Example:
+       fetchArchive {
+         url = https://github.com/NixOS/nix/archive/2.2.1.tar.gz;
+         hash = "sha512-U8y9gVgvjowXZ/lTp7fxqRrWFbxZwrbS4LY95XduiM2plvhQ37rJ5TACo/PHStCILSvhzHG19UBZ1bWP62jEgQ==";
+         inputs = [];
+       }
+
+       fetchArchive {
+         url = https://github.com/NixOS/nix/archive/2.2.1.zip;
+         hash = "sha512-U8y9gVgvjowXZ/lTp7fxqRrWFbxZwrbS4LY95XduiM2plvhQ37rJ5TACo/PHStCILSvhzHG19UBZ1bWP62jEgQ==";
+         inputs = [ unzip ];
+       }
+
+       fetchArchive {
+         url = https://deb.debian.org/debian/pool/main/a/apt/apt_1.4.8_arm64.deb;
+         hash = "sha512-/6NY2ZhfJIKA6Qzg5vBxVaG9qfR7TqF/kK2ntzwMGXGpg2ycopjUAtxLqqRsM87OZQsYS7hklQhHcvx/NVz3dQ==";
+         inputs = [ dpkg ];
+       }
+  */
   fetchArchive = callPackage ../build-support/fetch-archive { };
 
   fetchpatch = callPackage ../build-support/fetchpatch { };
