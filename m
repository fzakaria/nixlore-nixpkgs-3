From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Sun, 07 Jan 2018 11:10:37 +0000
Message-ID: <22437.c355814861@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-355814861
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the following (untested) code help?

```diff
diff --git a/nixos/modules/services/system/uptimed.nix b/nixos/modules/services/system/uptimed.nix
index b20d6096803..63efb6c0c10 100644
--- a/nixos/modules/services/system/uptimed.nix
+++ b/nixos/modules/services/system/uptimed.nix
@@ -42,6 +42,11 @@ in
         NoNewPrivileges         = "yes";
         ReadWriteDirectories    = stateDir;
         InaccessibleDirectories = "/home";
+        PermissionsStartOnly = true;
+        ExecStartPre            = [
+          "${coreutils}/bin/install --owner=uptimed -d /var/spool/uptimed"
+          "${coreutils}/bin/chown -R uptimed /var/spool/uptimed"
+        ];
         ExecStart               = "${pkgs.uptimed}/sbin/uptimed -f -p ${stateDir}/pid";
       };
```
