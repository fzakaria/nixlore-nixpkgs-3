From: "retrry" <retrry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "http-parser: Broken on Pure Darwin"
Date: Wed, 07 Sep 2016 21:43:07 +0000
Message-ID: <17609.c245428934@nixpkgs.nixlore.dev>
In-Reply-To: <17609@nixpkgs.nixlore.dev>
References: <17609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17609#issuecomment-245428934
X-GitHub-Login: retrry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @the-kenny and @dezgeg.
I had some time so I've tried to investigate this issue a bit. What do you think about a way, where we would patch gyp itself on Darwin to not err, when Xcode is not found?
There is a line in nodejs package definition: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/nodejs/nodejs.nix#L40
As I understand it patches out raised exception. When I add prePatch line like that to gyp package definition (in python-packages) I can compile http-parse without problems.

I'm hesitant to make a patch like this as I don't seem to grasp all implications of patching gyp on Darwin like that. What are your thoughts? I really would like to get rust building on Darwin again :)

```
$ nix-build -A http-parser
these derivations will be built:
  /nix/store/a7wp31nh8j7rg56jfd5ccijmcm9lc4gq-http-parser-2.7.1.drv
building path(s) ‘/nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1’
unpacking sources
unpacking source archive /nix/store/fj8sfbjk795yhbrmdkadd0z7hmgcq87s-v2.7.1.tar.gz
source root is http-parser-2.7.1
setting SOURCE_DATE_EPOCH to timestamp 1468797789 of file http-parser-2.7.1/test.c
patching sources
applying patch /nix/store/x3rg29m48h5lkn200mysqz3kr8vq7rz8-build-shared.patch
patching file http_parser.gyp
configuring
No receipt for 'com.apple.pkg.CLTools_Executables' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLILeo' found at '/'.

No receipt for 'com.apple.pkg.DeveloperToolsCLI' found at '/'.

building
make flags: SHELL=/nix/store/620nnk750xqfzh6rnmpk4vbsnj7if491-bash-4.3-p46/bin/bash   BUILDTYPE=Release 
  CC(target) out/Release/obj.target/http_parser/http_parser.o
  SOLINK(target) out/Release/libhttp_parser.dylib
  CC(target) out/Release/obj.target/http_parser_strict/http_parser.o
  SOLINK(target) out/Release/libhttp_parser_strict.dylib
  CC(target) out/Release/obj.target/test-nonstrict/test.o
  LINK(target) out/Release/test-nonstrict
  CC(target) out/Release/obj.target/test-strict/test.o
  LINK(target) out/Release/test-strict
installing
post-installation fixup
/nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1/lib/libhttp_parser.dylib: fixing dylib
/nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1/lib/libhttp_parser_strict.dylib: fixing dylib
stripping (with flags -S) in /nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1/lib 
patching script interpreter paths in /nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1
/nix/store/1h260mkn0j9igfzc5pfpnnaz77y0g94i-http-parser-2.7.1
```
