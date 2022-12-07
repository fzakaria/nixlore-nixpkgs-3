From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Snap support
Date: Wed, 07 Dec 2022 16:14:09 +0000
Message-ID: <30336.c1341215446@nixpkgs.nixlore.dev>
In-Reply-To: <30336@nixpkgs.nixlore.dev>
References: <30336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30336#issuecomment-1341215446
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RyzeNGrind Well I can tell you a few things as a guy who's been messing with Nix[OS] for a few months now, to illustrate my perspective. I think your intuition about Nix is largely correct; that's why a lot of us came here, and additionally I think it's cool that you were drawn here as a devops person, because mastering Nix[OS] (or Guix, just to be fair) would be a powerful tool in your toolbox. One possible place to start seeing how K8s might fit into the Nix[OS] picture might be https://nixos.wiki/wiki/Kubernetes (note: I haven't personally messed with k8s on nix, just steering you there!).

A few things to keep your expectations realistic:

1) The learning curve is not flat, it's rather steep, and lots of things are (under)documented, so you may need to spend time on google, forums, or nix-focused chat channels (there's a discord, and a matrix, and other locations) to get what you need to get done or earn the understanding you seek.

2) That said, you will probably hit a magic moment on this incline where you have things basically working, you understand enough to at least get something working, and then this happens: OMG. EVERY. MACHINE. I. OWN. NEEDS. TO. RUN. THIS. OS. :smile: I've seen this happen in myself, I've seen others online realize the same thing... The sheer leverage you get with declarative deterministic trivially-rollback-able config, like being able to just push builds to any of your machines over the wire or being able to just reboot into a previous configuration if something gets borked, or just having separate projects that all have their own dependency hierarchies without conflicting with each other, it's huge. I had a drive go bad for example a couple months ago and thanks to having the essential files in my home directory backed up and my machine config checked into source control, I was back up and running in under 2 hours (and that's mostly because I had to rebuild the custom ZFS-on-root config that is documented here: https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html)

3) The Nix language. You can get by for a while barely understanding it and just copying/pasting other people's configs, but eventually you'll want to understand what's going on there. It's been summarized as "JSON with pure functions" but it's a bit more than that and has a few quirky things about it (one that comes to mind is that assigning a list to an attribute actually appends those values to the existing list value of the attribute; you have to assign an empty list to clear it); a good interactive guide I found online is here: https://nixcloud.io/tour/ and the nixos search page has an "options" section that lets you search for any config option: https://search.nixos.org/options?

4) The word "derivation" scared me for a while. Do you understand the concept of "lockfiles"? (used in node, ruby and elixir, among other stacks)? A derivation is basically a lockfile for a particular app/component. Instead of just expressing the names and/or versions of any dependencies, it computes the actual hashes of the relevant commits or binaries (which encompasses EVERYTHING that piece of software needs to run) and stores them in a file called a "derivation" (extension `.drv`). There, you can now move on. ;) Regarding writing your own derivations in nix-lang, for now just find other people's code for something similar and modify it as needed. Expect to experiment.

On the "everything I own needs to run NixOS" front, here's a guy who built his own home router using nixos and loves it: https://skogsbrus.xyz/blog/2022/06/12/router/

Here's someone who came up with a MicroVM scheme that seems to work great: https://github.com/astro/microvm.nix

Anyway, I think you'll like it and can make it work for you, just expect to wade into the deep end for a while.

Back to regarding snaps specifically, this discussion mentions how Spotify is only reliably distributed as a snap currently, and provides a link to a recipe for it which might be helpful: https://discourse.nixos.org/t/installing-a-snap-package/11468/2 (I have Spotify installed and can attest to the fact that it runs well!)
