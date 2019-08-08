From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Thu, 08 Aug 2019 02:52:50 +0000
Message-ID: <66249.c519342559@nixpkgs.nixlore.dev>
In-Reply-To: <66249@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#issuecomment-519342559
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know what happened to this thread, but I can't read it.
> 

I'm sure i messed it up somehow, but not sure how.  Sorry :(

> I'll try responding like this:
> 
> > This doesn't work. It fails in "unpacking sources" phase, since no directory is actually created.
> 
> You need to do
> 
> ```
> sourceRoot= ".";
> ```
> 
> > > Whatever got unpacked should be in the $CWD for you to copy into $out
> > 
> > 
> > I don't follow. Please explain?
> 
> I mean `cp ucm $out/bin`
> 

Gotcha.  This (and adding an `unpackPhase` to the list) together worked.

> > > This is a binary package so it needs to be patched.
> > > You should be able to do this by adding autoPatchelfHook to nativeBuildInputs.
> > 
> > 
> > I don't really understand what this is. What needs to be patched? Can you explain @worldofpeace ? Thanks!
> 
> https://nixos.wiki/wiki/Packaging/Binaries explains this very well.
> Simply put the binary `ucm` won't work on NixOS without hardcoding libraries to runtime search path of the executable etc. You probably didn't notice this because this binary would work on MacOS by default.
> 

Oh interesting.  Yeah, i hadn't noticed this.  Fixed!

> By doing
> 
> > You should be able to do this by adding autoPatchelfHook to nativeBuildInputs.
> 
> it should take care of this for you completely, no need to patch it manually.
> 
> > Not sure what you'd prefer to see here. This software is called ucm, and it is (description) the Unison Codebase Manager. What do you recommend i put here?
> 
> I got this from their github
> "Modern, statically-typed purely functional language"

Updated!
