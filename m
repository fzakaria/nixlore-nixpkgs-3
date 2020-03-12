From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mysql: Error first init mysql databases
Date: Thu, 12 Mar 2020 18:01:34 +0000
Message-ID: <82428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82428
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Erorr  first init mysql databases if use package mariadb.server builded `withoutClient = true`

**To Reproduce**
Steps to reproduce the behavior:
1. Apply this patch
```
diff --git a/nixos/tests/mysql.nix b/nixos/tests/mysql.nix
index 924bac84e26..a4a245f4741 100644
--- a/nixos/tests/mysql.nix
+++ b/nixos/tests/mysql.nix
@@ -26,6 +26,13 @@ import ./make-test-python.nix ({ pkgs, ...} : {
       { pkgs, ... }:

       {
+        nixpkgs.overlays = [
+          (self: super: {
+            mariadb = super.mariadb.override {
+              withoutClient = true;
+            };
+          })
+        ];
         users.users.testuser = { };
         users.users.testuser2 = { };
         services.mysql.enable = true;

```
2. run command `nix-build nixos/tests/mysql.nix`

**Expected behavior**
Error running this command
```
cat /nix/store/36wz42cljwgx94kba5pgfavrkjw57g61-mysql_init.sql | /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql -u root -N
    rm /tmp/mysql_init
fi
```
```
l /nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql
ls: невозможно получить доступ к '/nix/store/9zjrpl0blyi7rzlzsd2nx4pjjacgpybx-mariadb-server-10.3.22/bin/mysql': No such file or directory

```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9-hardened, NixOS, 20.09.git.ee6a3c3bd0a (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre216451.ce961fad160"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

cc @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82428
