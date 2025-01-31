From: "anstylian" <anstylian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snarkos: 2.2.7 -> 5.1.1
Date: Fri, 31 Jan 2025 12:36:48 +0000
Message-ID: <378092.c2627175693@nixpkgs.nixlore.dev>
In-Reply-To: <378092@nixpkgs.nixlore.dev>
References: <378092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378092#issuecomment-2627175693
X-GitHub-Login: anstylian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250131123648.s-pGaqoYZRNiVfj6H1-Sh-4Gr1DPY21FvqPLbzp3l04@z>

> > > > When running `snarkos --version` should return something like this:
> > > > ```shell
> > > > snarkos --version
> > > > snarkos 3.1.0 refs/heads/staging e582dc80b8d12c13a5b2c755d3e765779908d21f features=[]
> > > > ```
> > > > 
> > > > 
> > > >     
> > > >       
> > > >     
> > > > 
> > > >       
> > > >     
> > > > 
> > > >     
> > > >   
> > > > How can I get the commit hash and refs while building the package? https://github.com/ProvableHQ/snarkOS/blob/8235503f227161258cca747a2a52349da4a7a33e/snarkos/main.rs#L53
> > > 
> > > 
> > > You can use substitution or create a patch. If you choose to use `substituteInPlace`, I suggest to write it within the `postPatch` phase.
> > 
> > 
> > Can you elaborate a bit more, how this will work? I have try to do something like this [link](https://github.com/NixOS/nixpkgs/blob/cc038f1037a4a87d27195fdb0a1edd527cea1512/pkgs/applications/blockchains/polkadot/default.nix#L29) but I didn't managed to get it working
> 
> I was thinking about patching the Rust code directly before the build time (these lines https://github.com/ProvableHQ/snarkOS/blob/8235503f227161258cca747a2a52349da4a7a33e/snarkos/main.rs#L54-L56) I feel like the link you sent is for another case.

Is there a way to set those environment variables? 
I prefer to leave patching as a last resort
