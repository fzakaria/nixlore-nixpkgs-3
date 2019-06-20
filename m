From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Thu, 20 Jun 2019 20:34:29 +0000
Message-ID: <63494.c504172867@nixpkgs.nixlore.dev>
In-Reply-To: <63494@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#issuecomment-504172867
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think whether you prefer to use `substituteInPlace` on the config file or write a bespoke config using `pkgs.writeText` and then wrap the executable with `makeWrapper` is up to you, honestly. If the configuration isn't especially complicated I'd probably use `pkgs.writeText` as it's a little less fragile, but you'd have to play with it.

I agree. I really don't know enough about the `why3` configuration language though, and how smart `why config --detect-provers` is. So I'll see if I can rig up something with `pkgs.writeText`, but I'm curious if you guys know more about `why3` and have opinions about if that's feasible/robust or not.

> One question is, can why3 load/merge multiple config files? I.e. if I point it to load `provers.conf` (containing a bunch of hardcoded absolute store paths), can I also load `$HOME/.config/why3.conf` (or whatever) too, and have the values merged? That would be the ideal case: we could just write out part of a config file that specifies the solver paths, and let other config options default/use what the user specifies.

I think that using the `--extra-config` argument, as François suggested, takes care of this. I haven't tested it with another config, but it gives the following reassuring message when I run `why3`:
```
[Config] reading extra configuration file /nix/store/...-why3-1.2.0-with-provers-conf/share/why3/why3.conf
```
