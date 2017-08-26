From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: support on Darwin
Date: Sat, 26 Aug 2017 10:38:44 +0000
Message-ID: <8849.c325113363@nixpkgs.nixlore.dev>
In-Reply-To: <8849@nixpkgs.nixlore.dev>
References: <8849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8849#issuecomment-325113363
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After stepping through the segfault with gdb it turns out there is some kind of locale problem.
`LC_ALL=C wine64 ~/Downloads/notepad++.exe` produces the following situation. The error message saying it misses the FreeType fonts can also be seen in the screenshot. 
```
Wine cannot find the FreeType font library.  To enable Wine to
use TrueType fonts please install a version of FreeType greater than
or equal to 2.0.5.
http://www.freetype.org
```
Seems putting it in the buildInputs is not quite enough.

![notepad++](https://user-images.githubusercontent.com/3287933/29740612-bd5563ca-8a5a-11e7-8fce-39c89b9376e0.png)
