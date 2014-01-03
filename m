From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Fri, 03 Jan 2014 12:32:25 +0000
Message-ID: <1302.c31519925@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-31519925
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat: Thanks for noticing and getting the log.

Hm, what does the shebang in guile-config look like? (My machine is busy building stdenv-updates now, so I don't yet have access to the build-env in which this error happened.)
```
+++ head -1 /nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile-config
+++ tail -c +3
++ oldInterpreterLine='/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile \'
++ read oldPath arg0 args
+ exitHandler
```
From your log it seems to contain a backslash, at the very end. Reproducing the error in a plain shell:
```
bash$ oldInterpreterLine='/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile \'
bash$ echo $oldInterpreterLine
/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile \
bash$ read oldPath arg0 args <<< "$oldInterpreterLine"
bash$ echo $?
1
```
I don't understand where the '\' comes from, but a possible workaround might be to ignore the `read` error. Even though `read` fails, $oldPath gets a (correct) value and $arg0 and $args are empty.
```
bash$ echo $oldPath
/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile
bash$ echo $arg0

bash$ echo $args

bash$
```
But of course, I'd really like to understand where the '\' at the end of the shebang comes from....
