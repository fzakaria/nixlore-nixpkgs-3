From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mqttx-cli: 1.12.1 -> 1.14.1
Date: Sat, 02 Jan 2027 08:23:50 +0000
Message-ID: <610485.patch.972cd9871a7a@nixpkgs.nixlore.dev>
In-Reply-To: <610485@nixpkgs.nixlore.dev>
References: <610485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610485/commits/972cd9871a7a3020e6232ece67051a59965b7bd8
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/emqx/MQTTX/releases/tag/v1.14.1

Although this package is listed in the CVE tracker, it does not use the vulnerable desktop features.

Assisted-By: pi (gpt-6.2-sol)
---
 pkgs/by-name/mq/mqttx-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mq/mqttx-cli/package.nix b/pkgs/by-name/mq/mqttx-cli/package.nix
index 0239d28eadfb..c5497e3f3c7a 100644
--- a/pkgs/by-name/mq/mqttx-cli/package.nix
+++ b/pkgs/by-name/mq/mqttx-cli/package.nix
@@ -12,18 +12,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mqttx-cli";
-  version = "1.12.1";
+  version = "1.14.1";
 
   src = fetchFromGitHub {
     owner = "emqx";
     repo = "MQTTX";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aUxhCUx89Qrqkv0zvgMZhC6SUQlxFoJs2elYtUlMio4=";
+    hash = "sha256-wMRIP4ryuTdjfQs3HO5RlZm/VjDiNtFOAzFZcL9tEb0=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/cli/yarn.lock";
-    hash = "sha256-bhqZLZRRAgsvxo2uAS7x77b5OtGn6x/M2tM72UI1Ayc=";
+    hash = "sha256-I+r36yMORYpv4DTNweGdQRHVDYdC1a6DIN0hxs6Jjh8=";
   };
 
   nativeBuildInputs = [
