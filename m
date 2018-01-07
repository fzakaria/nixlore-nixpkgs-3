From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Sun, 07 Jan 2018 22:03:58 +0000
Message-ID: <18315.c355856519@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-355856519
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley Here is how I work with `buildEnv`s. My approach has changed quite a bit since my last reply to this thread in Feb 2017.

I've restructured all of my `buildEnv`s, plus the packages that they incorporate, so that they're part of an overlay. I import this overlay into my Nix environment to make the `buildEnv`s visible to `nix-env`. 

I've also created a Hydra-style `release.nix` that instantiates the `buildEnv`s, plus whatever other one-off packages I might want to have available, as Hydra jobs. My Hydra builds everything that's part of the `release.nix` output attrset whenever the repo changes. You can see this in action here: https://github.com/dhess/nixpkgs-dhess/blob/4e814fab7e2eb58ed5353b19c87f5221c7c56d9e/jobsets/release.nix

You don't need a Hydra to take advantage of this approach. You can just run `nix-build jobset/release.nix -A x86_64-darwin` from the top of the repo and build the products directly on your workstation (or even remotely if you have remote build machines defined).

The `nix-build` is an extra step versus what you're doing now, but it's easy enough to add that to a script that also wraps the `nix-env -u --leq` bit as well.

Of course, this is not a drop-in replacement for what you're doing with `myEnvFun` due to the functional differences between `nix-shell` and `myEnvFun`, but it solves the problem of making packages available at all times, even if they're not currently in your environment.

I don't know if there's a direct solution to your `nix copy` issue as I don't take that approach to get packages on my other Macs. With this new system I'm using, the Hydra provides a binary cache of the `release.nix` evaluations, so that is where all of my Macs get their updates. Before I set up a Hydra, I just wrote a simple `nix-binary-cache-update` script that pushed the products I built on my desktop Mac to an S3 binary cache, and I added the URL for that binary cache to the `nix.conf` on my other Macs so that they would look there first before building updates themselves. Again, not the same as what you're doing now, and probably not as efficient as an `scp` over the local network, but do-able. (One advantage of the S3 approach is that you can still get the packages if you leave the house and forgot to `nix copy` to the laptop first.)
