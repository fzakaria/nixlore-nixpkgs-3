From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:41:33 +0000
Message-ID: <604293.c7957199441@nixpkgs.nixlore.dev>
In-Reply-To: <604293@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#issuecomment-7957199441
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222154133.f_7jyfAgED76_tBi8UHC4cjDobZGoro1tKchsOV4Zgw@z>

> Now I get how this interface works ...
> 
> I don't get why you deleted the comments? I specifically put them in to give the flags a reason to exists. This is not the Pumpkin repo and Alex is not involved with this flake at all. So why did you delete them?

As I mentioned, when I first went through the code here, I was under the impression those comments and the associated variables were specific to the `nixpkgs` build process, the machines or VMs used for it, and that this was a necessary adaptation from the source repo.

So, when I want looking around in their `flake.nix` and found that there weren't any comments there and that one of the environment three variables was absent, I figured I would match the source to try and see if it built correctly, which it did.

There were also a few other inconsistencies here that arose from the mismatched package and source versions, and a few changes were seemingly missing here. For example, the fact that Mojang's `server.jar` had to be fetched now, among other things. All in all, the build had only been passing here for the past two versions because the version that was actually being built was two versions old.

So after coming to realize that all of this stemmed from this one version mismatch, I decided to try and work from a clean slate, and began adapting the contents from Pumpkin's `flake.nix` to try and see if it would even build, as it was faster than trying to patch what was already there.

Since I was under the impression that the initial comments were there to document a reasoning specific to `nixpkgs`, and the environment variables that were now there only came from their `flake.nix`, which didn't contain any comments, I thought I would leave it like that and mention it in this PR for you to examine :)

Sorry for the lengthy explanation, but I hope it clears things up a bit!
