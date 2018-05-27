From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] support older Nix versions by falling back to curl
Date: Sun, 27 May 2018 18:39:59 +0000
Message-ID: <41147.patch.2a5e4126170d@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/2a5e4126170dfc8ee1d2ee419b39d08b1fa18494
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 3fb33fb9ce3f..9af0f8c1794b 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -52,8 +52,10 @@
   # Passthru information, if any.
 , passthru ? {}
 } @ args:
-# Fallback to fetchurlCurl when arguments are used that are not supported by the Nix-builtin fetchurl.
-if curlOpts != ""
+# Fallback to fetchurlCurl when builtin:fetchurl is not supported
+# or arguments are used that are not supported by the Nix-builtin fetchurl.
+if (builtins.compareVersions "2.0" builtins.nixVersion >= 0)
+|| curlOpts != ""
 || netrcPhase != null
 || postFetch != ""
 || downloadToTemp
