From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Tue, 12 Apr 2016 20:40:08 +0000
Message-ID: <11861.c209093309@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-209093309
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got past the error as well by not depending on mysql, now getting the same error as you:
```
generators/mac/pbuilder_pbx.cpp:56:10: fatal error: 'ApplicationServices/ApplicationServices.h' file not found
#include <ApplicationServices/ApplicationServices.h>
         ^
1 error generated.
Makefile:315: recipe for target 'pbuilder_pbx.o' failed
make: *** [pbuilder_pbx.o] Error 1
builder for ‘/nix/store/wrs6fhpqlx55bdjmx9z78y143yssvfhq-qt-mod-4.8.7.drv’ failed with exit code 2
```
looks like qt4 is broken on osx or something similar? /cc @ttuegel @copumpkin
