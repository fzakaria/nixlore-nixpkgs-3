From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compilation regression due to CC and CXX being set
Date: Sun, 25 Jan 2015 15:37:36 +0000
Message-ID: <5949.c71377672@nixpkgs.nixlore.dev>
In-Reply-To: <5949@nixpkgs.nixlore.dev>
References: <5949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71377672
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@viric, as far as I know, the main thing is that many builds assume CC=gcc
unless told otherwise. Given that clang isn't gcc and doesn't have a script
called gcc, that's problematic when we have a clang stdenv. Less
importantly, there's also the fact that a whole bunch of packages store
their CC value in their $out directory under *-config scripts that will
tell you what the package was built with. If you leave CC unset in these
cases, the configure script finds an absolute path to the compiler and then
retains a runtime dependency on it due to the script.

There might be other reasons to set it, but that's what comes to mind.

On Sun, Jan 25, 2015 at 10:27 AM, viric notifications@github.com wrote:

> Cross compiling, the native and cross compilers usually have to coexist.
> That's
> why I asked why setting CC/CXX started to be required.
> 
> What was the problem solved by setting CC/CXX?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5949#issuecomment-71377285.
