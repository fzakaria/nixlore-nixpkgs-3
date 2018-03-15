From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: add a binary wheel release for Darwin
Date: Thu, 15 Mar 2018 17:09:03 +0000
Message-ID: <37044.c373452253@nixpkgs.nixlore.dev>
In-Reply-To: <37044@nixpkgs.nixlore.dev>
References: <37044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37044#issuecomment-373452253
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Hmm this is interesting...~~
```
  postFixup = lib.optionalString (!isPy3k) ''
    install_name_tool -id "$out/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so" \
      "$out/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so"

    install_name_tool -change "@rpath/libtensorflow_framework.so" \
      "$out/lib/python2.7/site-packages/tensorflow/libtensorflow_framework.so" \
      "$out/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so"
  '';
```
~~Which changes `otool -L <outpath>/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so` output from~~
```
/nix/store/0vbwkg50jirxlipi69qr631bnwj9qjjw-python2.7-tensorflow-1.5.0/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so:
	@rpath/_pywrap_tensorflow_internal.so (compatibility version 0.0.0, current version 0.0.0)
	@rpath/libtensorflow_framework.so (compatibility version 0.0.0, current version 0.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1252.0.0)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1450.15.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 58286.31.2)
```
~~to fully resolved paths:~~
```
/nix/store/vq1s9dzws7y4648gw4m6lfq1qmzf41px-python2.7-tensorflow-1.5.0/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so:
	/nix/store/vq1s9dzws7y4648gw4m6lfq1qmzf41px-python2.7-tensorflow-1.5.0/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/vq1s9dzws7y4648gw4m6lfq1qmzf41px-python2.7-tensorflow-1.5.0/lib/python2.7/site-packages/tensorflow/libtensorflow_framework.so (compatibility version 0.0.0, current version 0.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1252.0.0)
	/System/Library/Frameworks/IOKit.framework/Versions/A/IOKit (compatibility version 1.0.0, current version 275.0.0)
	/System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation (compatibility version 150.0.0, current version 1450.15.0)
	/System/Library/Frameworks/Security.framework/Versions/A/Security (compatibility version 1.0.0, current version 58286.31.2)
```
~~Additionally, `nm -g <outpath>/lib/python2.7/site-packages/tensorflow/python/_pywrap_tensorflow_internal.so | grep _PyUnicodeUCS2_AsASCIIString` shows that the symbol does exist in the file ...~~

~~[I wonder if this has anything to do with it?](https://stackoverflow.com/a/39519008), as the wheel links to the system's libsystem as opposed to nix's~~

Looks like its a python unicode error: python27 in nix is compiled with UCS-4 while the tf wheel is compiled with older UCS-2.
```
nm -m /nix/store/4llw0i5jbb7p5n0r58w9z0azqgx5wk09-python-2.7.14/lib/libpython2.7.dylib | grep _PyUnicodeUCS4_AsASCIIString
00000000000792f0 (__TEXT,__text) external _PyUnicodeUCS4_AsASCIIString
```
while the symbol not found is _PyUnicodeUCS2_AsASCIIString
Which means it may not be possible to support tf-py27 on Darwin from wheel. Py36 is unaffected :/
