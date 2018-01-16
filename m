From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] patchShebangs and cross: what tools to use?
Date: Tue, 16 Jan 2018 22:34:31 +0000
Message-ID: <33956.c358130702@nixpkgs.nixlore.dev>
In-Reply-To: <33956@nixpkgs.nixlore.dev>
References: <33956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33956#issuecomment-358130702
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's inevitable that you need two (or more) variants of `patchShebangs` (or a command-line flag maybe). Consider e.g:

````
   preConfigure = ''
        # assume ./configure has #!/bin/bash
        patchShebangs ./configure
   '';
   postInstall = ''
       # assume $out/bin/foo has also #!/bin/bash
       patchShebangs $out/bin/
   '';
````
where the two exact same commands (well, modulo filename) need to give a different result.

> Actually, is there any reason for the outputs of a cross-built derivation to have dependencies on things from buildPackages?

`.dev` outputs when compiling stuff that have plugin APIs and such. E.g. if you look in `linux.dev` there's bunch of binaries that need to be run on the build platform when compiling external kernel modules, so they'd depend on build glibc, etc.
