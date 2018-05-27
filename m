From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] fixed formatting
Date: Sun, 27 May 2018 18:39:54 +0000
Message-ID: <41147.patch.6e5306cdb694@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147/commits/6e5306cdb69456e2e4c88b7ef138fe8fa9e34b8e
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 8ceb50ac5054..0057a9e3fbe0 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -53,7 +53,14 @@
 , passthru ? {}
 } @ args:
 # Fallback to fetchurlCurl when arguments are used that are not supported by the Nix-builtin fetchurl.
-if curlOpts != "" || netrcPhase != null || postFetch != "" || downloadToTemp || showURLs || urls != [] || (lib.strings.hasPrefix "mirror:" url) then
+if curlOpts != ""
+|| netrcPhase != null
+|| postFetch != ""
+|| downloadToTemp
+|| showURLs
+|| urls != []
+|| (lib.strings.hasPrefix "mirror:" url)
+then
   fetchurlCurl args
 else
 let
