From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Feature/qt clang integration
Date: Sun, 12 May 2019 18:44:38 +0000
Message-ID: <61348.c491619199@nixpkgs.nixlore.dev>
In-Reply-To: <61348@nixpkgs.nixlore.dev>
References: <61348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61348#issuecomment-491619199
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Is it ok to depend on specific version of llvm libraries?
> 
> For something like qtcreator it is probably okay. Usually there are tight version constraints on apps like this anyway.
> 
> > * Is it ok to add depends for compiler or should i resolve qtc need for clang plugins in some other way?
> 
> This should be fine. Sometimes we can add runtime search paths for this kind of thing but llvm should be okay.
> 
> > * What is preferred method to change package sources? Instead of substituteInPlace i may create yet another .patch file.
> 
> .patch should definitely be used if you have something that is upstreamable. `substituteInPlace` is probably ok for cases like this where you are putting output paths in the source code. Ideally, packages would have configure options to set things like this (for instance, location of llvm), but it's not always worth maintaining.
> 
> > * Is there a name convention for .patch files?
> 
> No, but maybe there should be. If there's an upstream version, try to keep that name though.

Thank you for your answers.
