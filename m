From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'bower' utility is broken
Date: Sun, 11 Jan 2015 07:05:48 +0000
Message-ID: <5629.c69485878@nixpkgs.nixlore.dev>
In-Reply-To: <5629@nixpkgs.nixlore.dev>
References: <5629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5629#issuecomment-69485878
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try to install with nix-env -iA nixpkgs.nodePackages.bower
On Jan 11, 2015 8:02 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> It Works for me on latest master and on latest channel. Make sure that you
> update the channel and that you are installing from updated channel, also
> make sure you are using correct profile. I fixed node packages recursive
> dependencies 10 days ago and channel was updated 2days ago.
> On Jan 11, 2015 5:02 AM, "Ryan Mulligan" notifications@github.com wrote:
>
> > I was able to reproduce this.
> >
> > [ryantm@rtmnix:~]$ nix-env -i bin-bower
> > ...
> > ...
> > [ryantm@rtmnix:~]$ bower
> >
> > module.js:340
> >     throw err;
> >           ^
> > Error: Cannot find module 'es5-ext/object/assign'
> >     at Function.Module._resolveFilename (module.js:338:15)
> >     at Function.Module._load (module.js:280:25)
> >     at Module.require (module.js:364:17)
> >     at require (module.js:380:17)
> >     at Object.<anonymous> (/nix/store/ryfv788jsrpv8mww3h9vmxjmm22r8w7i-node-d-0.1.1/lib/node_modules/d/index.js:3:21)
> >     at Module._compile (module.js:456:26)
> >     at Object.Module._extensions..js (module.js:474:10)
> >     at Module.load (module.js:356:32)
> >     at Function.Module._load (module.js:312:12)
> >     at Module.require (module.js:364:17)
> >
> > [ryantm@rtmnix:~]$ uname -a
> > Linux rtmnix 3.14.27 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
> > [ryantm@rtmnix:~]$ nix-channel --list
> > nixos https://nixos.org/channels/nixpkgs-unstable
> >
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/issues/5629#issuecomment-69482835.
