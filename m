From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Sun, 09 Jul 2017 13:41:08 +0000
Message-ID: <27174.c313920587@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-313920587
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is a ugly workaround for qmake.
I have idea, to wrap it into intermediate derivation.
so instead
```
    buildInputs = [ qtbase qtgui otherQtBasedLib nonQtBasedLib
```
will be
```
     let qmakeEnv = makeQmakeBuildEnv [ qtbase qtgui otherQtBaseLib ];
     in
     mkDerivation {
          ...
          buildInputs = [qmakeEnv nonQtLib ];
     }
```
