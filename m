From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.02.09 -> 4.15.2018.03.22
Date: Tue, 27 Mar 2018 13:31:55 +0000
Message-ID: <37905.c376525899@nixpkgs.nixlore.dev>
In-Reply-To: <37905@nixpkgs.nixlore.dev>
References: <37905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37905#issuecomment-376525899
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote Kent about this, he replied:
```
The reason the makefile isn't using prefix for the initramfs dir is 
the initramfs tools don't check /usr/local/etc for scripts/hooks. I 
don't know what their reasoning for that is or if it's intentional, 
though. 

It does sound like the nix expression should be using DESTDIR and not 
PREFIX, if I follow you... and I am happy to pull whatever is needed 
for nix, as long as it doesn't break building the debian package 

On Tue, Mar 27, 2018 at 8:20 AM, Wout Mertens <wout.mertens@gmail.com> wrote: 
> Hi Kent, 
> 
> Please see https://github.com/NixOS/nixpkgs/pull/37905, what is happening is 
> that the Makefile is writing to /etc, because DESTDIR is unset but PREFIX is 
> set to the Nix output path. That latter is done so everything uses the full 
> path to the binary. 
> 
> Since I saw that you have nix expressions in the repo, I figured that maybe 
> you wanted to make sure it can build correctly without patches. Maybe the 
> right answer is that the build should be using DESTDIR, which would work if 
> the tools don't hardcode any paths? 
```
@Chiiruno so maybe we should be trying to use DESTDIR instead of PREFIX, but only if the code doesn't try to exec anything with a path.

Also, we should check what the initramfs file is that is put there, if it is needed we would need to have this file on NixOS. OTOH, I'm not sure that we use initramfstools?

Maybe we should add a makefile flag to just skip that whole part if it's not used on NixOS, but then if someone is using Nix on Debian they might need that.

What do you think?
