From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Release 14.12 - opendkim --> libmilter IPv6 enabling
Date: Sat, 17 Jan 2015 10:38:12 +0000
Message-ID: <5811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5811
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by default libmilter isn't compiled with the IPv6 support, because of that OpenDKIM fails to verify and postfix won't accept email:

```
Jan 17 10:01:39 mail opendkim[5628]: OpenDKIM Filter: connect[140678164576000]: unknown family 54
```

To remedy this following patch has to be applied:

```
[root@mail:~]# diff -u nixpkgs/pkgs/development/libraries/libmilter/default.nix.orig nixpkgs/pkgs/development/libraries/libmilter/default.nix
--- nixpkgs/pkgs/development/libraries/libmilter/default.nix.orig   2015-01-17 08:49:25.457835023 +0100
+++ nixpkgs/pkgs/development/libraries/libmilter/default.nix    2015-01-17 10:21:06.368600700 +0100
@@ -23,6 +23,7 @@
       define(\`confUBINDIR', \`$out/bin')
       define(\`confINCGRP', \`root')
       define(\`confLIBGRP', \`root')
+      APPENDDEF(\`confENVDEF', \`-DNETINET6')
     EOF
     sh Build -f ./a.m4
   '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5811
base-commit: ca6434dcaae1c622f3d332f78aeaff1690db80a1
