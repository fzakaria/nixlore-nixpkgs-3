From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 1.0.0 -> 1.0.1
Date: Sun, 02 Dec 2018 12:11:17 +0000
Message-ID: <51367.c443502859@nixpkgs.nixlore.dev>
In-Reply-To: <51367@nixpkgs.nixlore.dev>
References: <51367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51367#issuecomment-443502859
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would you mind updating the `postInstall` phase?
```diff
diff --git c/pkgs/tools/misc/yubikey-manager/default.nix i/pkgs/tools/misc/yubikey-manager/default.nix
index 5b96b7c18fc..0fefc3f25a9 100644
--- c/pkgs/tools/misc/yubikey-manager/default.nix
+++ i/pkgs/tools/misc/yubikey-manager/default.nix
@@ -30,8 +30,8 @@ pythonPackages.buildPythonPackage rec {
   ];
 
   postInstall = ''
-    mkdir -p $out/etc/bash_completion.d
-    _YKMAN_COMPLETE=source $out/bin/ykman > $out/etc/bash_completion.d/ykman.sh ||true
+    mkdir -p $out/share/bash-completion/completions/
+    _YKMAN_COMPLETE=source $out/bin/ykman > $out/share/bash-completion/completions/ykman || :
   '';
 
   # See https://github.com/NixOS/nixpkgs/issues/29169
```
the advantage of using `$out/share/bash-completion/completions/` is that they are lazy-loaded
