From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gradient: allow AF_NETLINK for server and worker
Date: Fri, 01 Jan 2027 16:04:26 +0000
Message-ID: <610204.patch.fb3cd3697205@nixpkgs.nixlore.dev>
In-Reply-To: <610204@nixpkgs.nixlore.dev>
References: <610204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610204/commits/fb3cd3697205ee0e9c30e3e6d8ea8572f0d50654
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/continuous-integration/gradient/default.nix | 1 +
 .../modules/services/continuous-integration/gradient/worker.nix  | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
index 7bd3fa70978f..119a331b1328 100644
--- a/nixos/modules/services/continuous-integration/gradient/default.nix
+++ b/nixos/modules/services/continuous-integration/gradient/default.nix
@@ -496,6 +496,7 @@ in
           RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
+            "AF_NETLINK"
             "AF_UNIX"
           ];
           RestrictNamespaces = true;
diff --git a/nixos/modules/services/continuous-integration/gradient/worker.nix b/nixos/modules/services/continuous-integration/gradient/worker.nix
index 4b616d14c2f3..f22c5d4f0a9b 100644
--- a/nixos/modules/services/continuous-integration/gradient/worker.nix
+++ b/nixos/modules/services/continuous-integration/gradient/worker.nix
@@ -168,6 +168,7 @@ in
           RestrictAddressFamilies = [
             "AF_INET"
             "AF_INET6"
+            "AF_NETLINK"
             "AF_UNIX"
           ];
           RestrictNamespaces = true;
