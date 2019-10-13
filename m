From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elinks does not detect spidermonkey
Date: Sun, 13 Oct 2019 08:59:47 +0000
Message-ID: <71063.c541400381@nixpkgs.nixlore.dev>
In-Reply-To: <71063@nixpkgs.nixlore.dev>
References: <71063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71063#issuecomment-541400381
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configure` of that elinks version searches for libraries `libjs.so`, `libsmjs.so` or `libmozjs.so`.  The libraries of spidermonkey are named `libmozjs185.so`, or `libmozjs-XX.so` for later versions (38, 52, 60 are on my system).  Patching `configure` to use the correct lib and using Spidermonkey 1.8.5 again ...

~~~
--- elinks-0.12pre6/configure.bak	2019-10-13 09:31:10.457274914 +0200
+++ elinks-0.12pre6/configure	2019-10-13 10:42:20.228698733 +0200
@@ -18077,13 +18077,13 @@
 	if test ! -d "$withval"; then
 		withval="";
 	fi
-	for spidermonkeydir in "$withval" "" /usr /usr/local /opt/spidermonkey /opt/js; do
-		for spidermonkeyinclude in "/include" "/include/js" "/include/smjs" "/include/mozjs"; do
-			for spidermonkeylib in js smjs mozjs; do
+	for spidermonkeydir in "$withval"; do
+		for spidermonkeyinclude in $spidermonkeydir/include/*js* ; do
+		    for spidermonkeylib in $spidermonkeydir/lib/libmozjs*.so; do
 				if test "$cf_result" = no &&
-				   test -f "$spidermonkeydir$spidermonkeyinclude/jsapi.h"; then
-					SPIDERMONKEY_LIBS="-L$spidermonkeydir/lib -l$spidermonkeylib"
-					SPIDERMONKEY_CFLAGS="-I$spidermonkeydir$spidermonkeyinclude"
+				        test -f "$spidermonkeyinclude/jsapi.h"; then
+					SPIDERMONKEY_LIBS=" $spidermonkeylib"
+					SPIDERMONKEY_CFLAGS="-I$spidermonkeyinclude"
 
 					LIBS="$SPIDERMONKEY_LIBS $LIBS_X"
 					CFLAGS="$CFLAGS_X $SPIDERMONKEY_CFLAGS"
~~~

... fails then during built; with errors like ...

~~~
spidermonkey.c:113:27: error: unknown type name 'JSScript'; did you mean 'JSString'?
~~~

... and lots of warnings.

Other Spidermonkey versions (38, 52, 60) seem to have a different API; there the configure checks fail to compile their test programs.
