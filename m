From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:44:49 +0000
Message-ID: <33903.rc161689249@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.1f026636ff6f@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.1f026636ff6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161689249
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
> @@ -0,0 +1,133 @@
> [...]
> +    buildLuaPath "$luaPath"
> +
> +    echo "wrapLuaProgram call with dir $dir"
> +    # Find all regular files in the output directory that are executable.
> +    if [ -d "$dir" ]; then
> +        echo "$dir is a folder"
> +        find "$dir" -type f -perm -0100 -print0 | while read -d "" f; do
> +            # Rewrite "#! .../env python" to "#! /nix/store/.../python".

 ```diff
-            # Rewrite "#! .../env python" to "#! /nix/store/.../python". 
+            # Rewrite "#! .../env lua" to "#! /nix/store/.../lua". 
```
