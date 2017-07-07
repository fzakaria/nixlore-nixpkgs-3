From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nonexistent directories in PATH
Date: Fri, 07 Jul 2017 17:32:49 +0000
Message-ID: <27195.c313745287@nixpkgs.nixlore.dev>
In-Reply-To: <27195@nixpkgs.nixlore.dev>
References: <27195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27195#issuecomment-313745287
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about something like this?
```patch
diff --git a/functions/fenv.apply.fish b/functions/fenv.apply.fish
index 34a25e3..6a68185 100644
--- a/functions/fenv.apply.fish
+++ b/functions/fenv.apply.fish
@@ -29,7 +29,10 @@ function fenv.apply
         set value (echo $variable | sed 's/[^=]*=//')
 
         if test "$key" = 'PATH'
-          set value (echo $value | tr ':' '\n')
+          for i in (echo $value | tr ':' '\n')
+            test -d "$i"; and set path $path "$i"
+          end
+          set value $path
         end
 
         set -g -x $key $value
```
