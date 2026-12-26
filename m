From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] hercules-ci-agent: fix `tests` eval
Date: Sat, 26 Dec 2026 20:31:43 +0000
Message-ID: <607759.patch.69cca3984db0@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/69cca3984db01653ea0138fd49893fac37a2442c
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

```
$ nix build --no-link -f. hercules-ci-agent.tests
error:
       … while evaluating the attribute 'nixos-simple-config'
         at pkgs/by-name/he/hercules-ci-agent/package.nix:55:9:
           54|         # Does not test the package, but evaluation of the related NixOS module.
           55|         nixos-simple-config =
             |         ^
           56|           (nixos {

       … while evaluating a branch condition
         at lib/asserts.nix:200:25:
          199|     in
          200|     if failedAssertions != [ ] then
             |                         ^
          201|       throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"

       … while evaluating the option `assertions':

       … while evaluating definitions from `nixos/modules/tasks/filesystems/zfs.nix':

       … while evaluating the option `boot.zfs.enabled':

       … while evaluating the option `boot.initrd.supportedFilesystems':

       … while evaluating the option `fileSystems."/".fsType':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `fileSystems."/".fsType' was accessed but has no value defined. Try setting the option.
```
---
 pkgs/by-name/he/hercules-ci-agent/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/hercules-ci-agent/package.nix b/pkgs/by-name/he/hercules-ci-agent/package.nix
index 103b86a53f9a..d5f590bb981e 100644
--- a/pkgs/by-name/he/hercules-ci-agent/package.nix
+++ b/pkgs/by-name/he/hercules-ci-agent/package.nix
@@ -55,6 +55,7 @@ pkg.overrideAttrs (
         nixos-simple-config =
           (nixos {
             boot.loader.grub.enable = false;
+            fileSystems."/".fsType = "bogus";
             fileSystems."/".device = "bogus";
             services.hercules-ci-agent.enable = true;
             # Dummy value for testing only.
@@ -67,6 +68,7 @@ pkg.overrideAttrs (
             {
               boot.loader.grub.enable = false;
               fileSystems."/".device = "bogus";
+              fileSystems."/".fsType = "bogus";
               services.hercules-ci-agent = {
                 enable = true;
                 package = pkgs.hercules-ci-agent;
