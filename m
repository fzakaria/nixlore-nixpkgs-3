From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 11:05:07 +0000
Message-ID: <2689.c60223165@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60223165
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the build logs and the flags Haddock shows us when it does fail very much suggests that it is in fact 2.14.3 being used: it is certainly not 0.14 or 0.14.3 which simply don't exist. On 7.8.2 it was reported as 0.14.0 and in actual fact 2.14.0 shipped with that GHC. Similarly with 7.8.3, 0.14.3 is being reported but 2.14.3 is what shipped. (Edit: there is a simple test we can do to ensure we are in fact running 2.14.3. Just use the ‘broken’ binary on a file that will demonstrate a behaviour unique to 2.14.3+ versions. An example is a bug I fixed for parsing identifiers with `^` in them. See `Bug298.hs` file in Haddock tree. If this links the identifiers properly then we are on at least 2.14.3. I question the need for such a test however but if it makes someone feel better then feel free to try it)

My guess is that there are some CPP mishaps on OSX again (this is not the first time) so something goes a bit wrong.

So if the only thing that is broken is the Haddock's reported version then this patch works around that. It may be the case that this workaround would just uncover extra bugs that were stopped by GHC failing soon enough.

Unless someone with OSX machine investigates more in depth (basically peek into the Paths_ file after cabal generates it and go from there depending on what version is stated) or allows another party to do so, there is nothing more we can do than that patch. I agree it is scary but it is the smallest patch I can think of that doesn't change behaviour for anything but that specific bug.

Further, we can't blame cabal or Haddock or CPP being used because we don't have enough info on where the problem happens so it's either
1. Do nothing, keep Hydra disabled
2. Wait until someone with OSX access steps up so we can properly find the culprit
3. Use the patch until 2. happens and we can blame and try to fix a specific thing. Even with 2., it might still be the case that such a patch will be needed as a temporary measure.

## 

Personally, the only reason I want to see this resolved is so that I can recommend nix to OSX users with straight face, and not obscuring the truth about broken GHC or no caches. I find it a bit strange that for a problem this big, we don't have many OSX users dropping everything trying to help fix it. Surely it takes a lot more time waiting for stuff to build locally than it would take to fix this. I thank @CRogers here who saved a lot of diving into irrelevant bits of cabal.
