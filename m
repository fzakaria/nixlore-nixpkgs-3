From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix error in writeNginxConfig
Date: Thu, 09 Apr 2026 20:05:52 +0000
Message-ID: <59181.rc3060369036@nixpkgs.nixlore.dev>
In-Reply-To: <59181.rc616469083@nixpkgs.nixlore.dev>
References: <59181@nixpkgs.nixlore.dev> <59181.rc616469083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59181#discussion_r3060369036
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -178,13 +178,20 @@ rec {
>    writeJSBin = name:
>      writeJS "/bin/${name}";
>  
> +  awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''

Yes, problem solved.
My works patch:
```diff
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 8f2110bdfa58..80a9f1c9eef5 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1094,14 +1094,6 @@ rec {
   */
   writeJSBin = name: writeJS "/bin/${name}";

-  awkFormatNginx = builtins.toFile "awkFormat-nginx.awk" ''
-    awk -f
-    {sub(/^[ \t]+/,"");idx=0}
-    /\{/{ctx++;idx=1}
-    /\}/{ctx--}
-    {id="";for(i=idx;i<ctx;i++)id=sprintf("%s%s", id, "\t");printf "%s%s\n", id, $0}
-  '';
-
   writeNginxConfig =
     name: text:
     pkgs.runCommandLocal name
@@ -1111,8 +1103,9 @@ rec {
         nativeBuildInputs = [ gixy ];
       } # sh
       ''
-        # nginx-config-formatter has an error - https://github.com/1connect/nginx-config-formatter/issues/16
-        awk -f ${awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
+        cp "$textPath" $out
+        ${pkgs.nginx-config-formatter}/bin/nginxfmt --max-empty-lines 0 $out
+        ${pkgs.gnused}/bin/sed -i 's/ ;/;/g' $out
         gixy $out || (echo "\n\nThis can be caused by combining multiple incompatible services on the same hostname.\n\nFull merged config:\n\n"; cat $out; exit 1)
       '';
```
Packages `nginx-config-formatter` supports reading content via a pipe, but I couldn't create a chain of commands - `cat "$textPath" | nginxfmt | sed`
