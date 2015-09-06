From: "novaluke" <novaluke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to install/use a specific package version?
Date: Sun, 06 Sep 2015 16:55:29 +0000
Message-ID: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682
X-GitHub-Login: novaluke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# July 2020 update

This issue is coming up on 5 years old at this point, and has gotten quite lengthy. While the issue may still be relevant, not all of the comments in this thread will be. [It has been suggested that you may find it more valuable to skip to the bottom of the thread](https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-658424656) in order to get a read on the current state of things, rather than working through it from start to finish.

Here's the original post:

---

> It provides . . . side-by-side installation of multiple versions of a package . . .
> _(From the [Nix page](https://nixos.org/nix/))_

I can't seem to find any way to install a specific package version, though - it seems like when installing a package you just get whatever is current in the channel you've subscribed to. If there's no way to request a specific package version, how is it possible to have "side-by-side installation of multiple versions"?

_(Note: I understand that some packages occasionally have more than one version available in the current state of the channel and can be accessed via eg. `package-name_1.2.3`, but this seems to be the rare exception and still doesn't allow specifying a specific version, just a choice from a few available versions.)_

---
#### Potential use cases:

**Solving dependency/Cabal hell:**
I found Nix through Haskell, where a lot of people offer it as a solution to "Cabal hell". However, if I can only install one version of a package via Nix, I can't solve the situation where I am working on two different projects with two different and incompatible dependency requirements.

**Testing against multiple versions of dependencies:**
Say I'm writing a library, for which I originally depended on `foo-1.0.0`. A year later I'm making updates and I want to use expand the upper bound of that dependency so that users aren't restricted to an old version of the dependency. I install `foo-1.5.0`, make a bunch of updates, verify that it works, but then want to double-check that everything still works with `foo-1.0.0`, because if the new changes don't work with it I'll have to change the lower bound of the dependency, potentially causing problems for users. However, not being able to specify to Nix that I want `foo-1.0.0`, I can't test against `foo-1.0.0` and can only state the dependency as `foo == 1.5.0`, instead of the more permissible (and usable) `foo >= 1.0.0 && foo <= 1.5.0`.

**Sharing build/development environments:**

> Nix makes it trivial to set up and share build environments for your projects
> _(From the [Nix page](https://nixos.org/nix/))_

I've seen people say that the ability to share build/development environments across the team solves the "Well it works on my machine" problem. However, if I send the environment (via default.nix/shell.nix etc.) to another developer to get them up to speed with the project, they may end up installing different versions of packages than me, since the packages channel may have progressed since I last installed/updated my packages. Now we're not on the same page any more and those subtle (and painful) differences and bugs can creep back in.

**Deploying to servers/CI/etc:**
In a similar vein to sharing development environments, it would be great to be able to use Nix to standardize the environment across all our develop/build/test/deploy phases/environments. However, since the channel could change at any point between these phases and we're not able to specify specific package versions, this isn't possible. For example, take the case where the project is deployed across multiple servers. Being in the cloud, they're ephemeral, so when one breaks for some reason it's destroyed and replaced with a new, healthy version. Except that the new version has to be brought up so speed and installs the project via Nix. Since the channel has been updated since the other servers were last updated, the new server is now running in a different environment and introduces potentially problematic inconsistencies to the system.

---

Now, these are all hypothetical - I don't actually have experience in any of these use cases but if my understanding is correct I can see them potentially cropping up. However, I can find no mention anywhere (despite very exhaustive searching) of anyone concerned about locking down package versions or installing specific versions when using Nix. If I'm the only one, perhaps I'm missing something fundamental here and barking up the wrong tree?

**I just can't see how Nix can deliver the benefits everyone says it does without giving users a way to specify specific package versions - is there really no way to do this, or am I misunderstanding the whole system?**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9682
