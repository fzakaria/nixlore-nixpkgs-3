From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-msgpack test fails when building on my machine due to encoding
Date: Sun, 11 Nov 2018 13:43:51 +0000
Message-ID: <50231.c437671332@nixpkgs.nixlore.dev>
In-Reply-To: <50231@nixpkgs.nixlore.dev>
References: <50231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50231#issuecomment-437671332
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch correspondingly makes it work for me, but I don't like it because I don't understand why it's necessary:
```patch
Author: Niklas Hambüchen <mail@nh2.me>
Date:   Sun Nov 11 14:39:48 2018 +0100

    u-msgpack-python: Workaround for #50231 encoding issue

diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index bab0bc28850..4a88c99ac4d 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -20,6 +20,9 @@ buildPythonPackage rec {
   buildInputs = [ glibcLocales ];
 
   checkPhase = ''
+    # See https://github.com/NixOS/nixpkgs/issues/50231
+    export PYTHONIOENCODING=utf-8
+
     ${python.interpreter} -m unittest discover
   '';
 
```
