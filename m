From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: init at 0.9.7
Date: Fri, 13 Jul 2018 09:35:45 +0000
Message-ID: <43447.rc202296955@nixpkgs.nixlore.dev>
In-Reply-To: <43447.rc202290667@nixpkgs.nixlore.dev>
References: <43447@nixpkgs.nixlore.dev> <43447.rc202290667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43447#discussion_r202296955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lollypop-portal/default.nix b/pkgs/misc/lollypop-portal/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  postFixup = ''
> +    buildPythonPath "$out/libexec/lollypop-portal $pythonPath"
> +
> +    wrapProgram $out/libexec/lollypop-portal \

Works for me:

```diff
--- a/pkgs/misc/lollypop-portal/default.nix
+++ b/pkgs/misc/lollypop-portal/default.nix
@@ -14,7 +14,7 @@
      sha256 = "0rn5xmh6391i9l69y613pjad3pzdilskr2xjfcir4vpk8wprvph3";
   };
 
-  nativeBuildInputs = [ 
+  nativeBuildInputs = [
     gobjectIntrospection
     meson
     ninja
@@ -41,15 +41,12 @@
     pycairo
   ];
 
-  dontWrapGApps = true;
-
-  postFixup = ''
+  preFixup = ''
     buildPythonPath "$out/libexec/lollypop-portal $pythonPath"
-
-    wrapProgram $out/libexec/lollypop-portal \
-      "''${gappsWrapperArgs[@]}" \
-        --prefix PYTHONPATH : "$program_PYTHONPATH" \
-        --prefix PATH : "${stdenv.lib.makeBinPath [ easytag kid3 ]}"
+    gappsWrapperArgs+=(
+      --prefix PYTHONPATH : "$program_PYTHONPATH"
+      --prefix PATH : "${stdenv.lib.makeBinPath [ easytag kid3 ]}"
+    )
   '';
 
   meta = with stdenv.lib; {
```
