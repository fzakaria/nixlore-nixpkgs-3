From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python distutils does not use C++ compiler on darwin
Date: Sun, 02 Oct 2016 22:59:10 +0000
Message-ID: <18729.c251002175@nixpkgs.nixlore.dev>
In-Reply-To: <18729@nixpkgs.nixlore.dev>
References: <18729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18729#issuecomment-251002175
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding was that distutils1 doesn't really support c++ (http://bugs.python.org/issue1222585) and things only work because gcc automatically switches to c++. Same happens with Apple Clang. I guess, the easiest way to fix this would be to not bother and just supply `CC=$CXX` where needed. Or we could patch the distutils.
