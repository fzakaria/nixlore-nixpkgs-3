From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 26 Nov 2018 21:13:59 +0000
Message-ID: <41340.c441800078@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-441800078
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once we have that fixed, we can move on to using response files when we invoke the compiler, and that should be pretty straightforward. But there's not much point doing that until the `-filelist` thing is implemented. Since I've been testing it anyway, though, it should be something like this:

```diff
diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 8003fe1d8f3..cdc3b1ce86d 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -180,7 +180,10 @@ fi

 PATH="$path_backup"
 # Old bash workaround, see above.
-exec @prog@ \
+responseFile=$(mktemp)
+printf "%q " \
     ${extraBefore+"${extraBefore[@]}"} \
     ${params+"${params[@]}"} \
-    ${extraAfter+"${extraAfter[@]}"}
+    ${extraAfter+"${extraAfter[@]}"} \
+    > "$responseFile"
+exec @prog@ "@$responseFile"
```
