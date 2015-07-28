From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Steam: use native NixOS libraries instead of Steam Runtime
Date: Tue, 28 Jul 2015 15:36:17 +0000
Message-ID: <8299.c125656407@nixpkgs.nixlore.dev>
In-Reply-To: <8299@nixpkgs.nixlore.dev>
References: <8299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-125656407
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds very nice! This would improve things for Runtime users too -- no more LD_PRELOAD indecency if we would craft /lib carefully. I imagine Runtime will be disabled always and `withRuntime` would control number of overridden libraries (required vs all which we can do).

Please look into this!

On July 28, 2015 4:27:04 PM GMT+03:00, Christoph Hrdinka notifications@github.com wrote:

> Yes your are right. Opt-In is better. I got a bit too euphoric about
> this changes because I am pretty annoyed by Steam and its issues.
> `pkgs.atk` works for me as well.
> 
> Some Valve games like Counter Strike Source ship and use
> `vguimatsurface.so`. This library needs the following additions in
> `multiPkgs`:
> - pkgs.xlibs.libXxf86vm
> - pkgs.xlibs.libXau
> - pkgs.xlibs.libXdmcp
> - llibgcrypt.so.11 when I am using NIxOS grcypt it fails with
>   `GCRYPT_1.2 not found`; so it actually needs this version
> 
> Another idea is to ship both the steam runtime and NixOS libraries.
> We could add another top level directory to the chroot which contains
> the official steam runtime. The Directory layout would then look like
> this:
> 
> ```
> /bin
> …
> /lib                 -> links to lib32
> /lib32               -> NixOS 32bit libraries
> /lib64               -> NixOS 64bit libraries
> /steam-runtime/lib32 -> steam 32bit libraries
> /steam-runtime/lib64 -> steam 64bit libraries
> ```
> 
> During the installation process we could strip out all library links
> from the steam-runtime/lib\* directories. In the end the steam runtime
> should only consist of libraries tagged with versions. Consider this
> example:
> 
> ```
> /lib/libxyz.so   -> libxyz.so.2.3
> /lib/libxyz.so.2 -> libxyz.so.2.3
> /lib/libxyz.so.2.3
> 
> /steam-runtime/lib32/libxyz.so.0 -> libxyz.so.0.9
> /steam-runtime/lib32/libxyz.so.0.9
> ```
> 
> After adding steams runtime folder to `LD_LIBRARY_PATH` as well as
> NixOS, apps will be able to choose which version they like. Binaries
> linked to specific Steam versions will use these while apps linking
> just against a library without a version annotation will link against
> the one provided by NixOS.
> 
> What do you think—should I try this out?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/8299#issuecomment-125605478

## 

Sent from my Android device with K-9 Mail. Please excuse my brevity.
