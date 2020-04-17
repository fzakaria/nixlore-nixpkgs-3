From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] neomutt: 20180716 -> 2019-10-25
Date: Fri, 17 Apr 2020 08:44:57 +0000
Message-ID: <85434.patch.1610f85cd152@nixpkgs.nixlore.dev>
In-Reply-To: <85434@nixpkgs.nixlore.dev>
References: <85434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85434/commits/1610f85cd1526bf302a8486986ccb75e84bdd583
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported to stable to fix:

    https://github.com/neomutt/neomutt/issues/1373

which includes the following patch:

    https://github.com/Austin-Ray/neomutt/commit/46eb0a5f275041fc92c2772afd0fd812bae891bd

but the patch itself does not apply cleanly to 20180716, thus we need to
update neomutt.

https://github.com/neomutt/neomutt/releases/tag/2019-10-25
(cherry picked from commit b83908f1ed2ba67edbccb9eba4ba761794a441a3)
---
 .../applications/networking/mailreaders/neomutt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
index 615b810d0029..d3a3e8143afa 100644
--- a/pkgs/applications/networking/mailreaders/neomutt/default.nix
+++ b/pkgs/applications/networking/mailreaders/neomutt/default.nix
@@ -4,14 +4,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "20180716";
+  version = "2019-10-25";
   pname = "neomutt";
 
   src = fetchFromGitHub {
     owner  = "neomutt";
     repo   = "neomutt";
-    rev    = "neomutt-${version}";
-    sha256 = "0im2kkahkr04q04irvcimfawxi531ld6wrsa92r2m7l10gmijkl8";
+    rev    = version;
+    sha256 = "0hy6rxgm3acjqxpf4ss7391kps4g06fbjhbpgv1jdrj1y9kv0rm1";
   };
 
   buildInputs = [
