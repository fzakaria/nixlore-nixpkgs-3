From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding Clang to the buildInputs breaks G++/GCC linkage step
Date: Fri, 25 Jan 2019 22:48:42 +0000
Message-ID: <29877.c457760486@nixpkgs.nixlore.dev>
In-Reply-To: <29877@nixpkgs.nixlore.dev>
References: <29877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29877#issuecomment-457760486
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it is still an issue. clang brings that flag that breaks gcc (g++: error: unrecognized command line option '-stdlib=libstdc++'; did you mean '-static-libstdc++'?) and clang-unwrapped cannot find system includes (fatal error: 'stdio.h' file not found).
