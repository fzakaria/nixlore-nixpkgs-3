From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darcs broken in master
Date: Tue, 14 Feb 2017 12:01:55 +0000
Message-ID: <22765.c279689662@nixpkgs.nixlore.dev>
In-Reply-To: <22765@nixpkgs.nixlore.dev>
References: <22765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22765#issuecomment-279689662
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I prefer issues like that one to be resolved by, first of all, reporting it upstream. Once that's done, local actions inside of Nixpkgs in order of preference are:

 1. `doJailbreak` the build,
 2. `dontCheck` the build,
 3. add old package versions to Nixpkgs and override the build inputs.

Now, in case of `darcs` (1) is almost certainly not going to work and (2) is what we do anyway because the tests did not succeed on Nixpkgs for older versions of `darcs` either. So (3) is probably the only realistic option. You *might* get away with manually jailbreak the `darcs.cabal` file `sed` or by adding appropriate patches, because jailbreaking actually might help, it's just that `jailbreak-cabal` can't do it properly on its own.
