From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] genxword: init at 2.0.1
Date: Sun, 10 May 2020 20:24:55 +0000
Message-ID: <87477.rc422695695@nixpkgs.nixlore.dev>
In-Reply-To: <87477.patch.4e5e0fd15455@nixpkgs.nixlore.dev>
References: <87477@nixpkgs.nixlore.dev> <87477.patch.4e5e0fd15455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87477#discussion_r422695695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/genxword/default.nix b/pkgs/applications/misc/genxword/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pango
> +    gtksourceview3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pycairo
> +    pygobject3
> +  ];

Currently, the executables are wrapped twice, so:

```diff
diff --git i/pkgs/applications/misc/genxword/default.nix w/pkgs/applications/misc/genxword/default.nix
index ff2ec537d61..215542003ad 100644
--- i/pkgs/applications/misc/genxword/default.nix
+++ w/pkgs/applications/misc/genxword/default.nix
@@ -36,6 +36,12 @@ python3.pkgs.buildPythonApplication rec {
     pygobject3
   ];
 
+  # to prevent double wrapping
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # there are no tests
   doCheck = false;
 ```
