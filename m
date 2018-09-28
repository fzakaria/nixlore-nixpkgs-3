From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: syntax highlight previews by default
Date: Fri, 28 Sep 2018 09:28:50 +0000
Message-ID: <47432.c425378533@nixpkgs.nixlore.dev>
In-Reply-To: <47432@nixpkgs.nixlore.dev>
References: <47432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47432#issuecomment-425378533
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use pygments instead, it has nix support but it will probably increase the closure even more:
```patch
--- a/pkgs/applications/misc/ranger/default.nix
+++ b/pkgs/applications/misc/ranger/default.nix
@@ -24,6 +24,9 @@ python3Packages.buildPythonApplication rec {
   '';
 
   preConfigure = ''
+    sed -i -e 's|# pygmentize|${python3Packages.pygments}/bin/pygmentize|' \
+      ranger/data/scope.sh
+
     substituteInPlace ranger/data/scope.sh \
       --replace "/bin/echo" "echo"

 ```
