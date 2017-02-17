From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP, don't merge] make-disk-image: change to be less VM-centric
Date: Fri, 17 Feb 2017 16:14:43 +0000
Message-ID: <21943.c280693289@nixpkgs.nixlore.dev>
In-Reply-To: <21943@nixpkgs.nixlore.dev>
References: <21943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21943#issuecomment-280693289
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @domenkozar I'm almost ready to push my refactoring of this and `nixos-install` (I'll probably make a separate PR for it). I think it makes more sense than the current one and will allow this image builder (and others we might want to write!) to share all the core NixOS filesystem logic. Here's a quick sketch of it, just in case you have early feedback:

`nixos-prepare-root` is a new script that lives adjacent to `nixos-install`. It's designed to work fully rootless, and explicitly deals with no host Nix-isms. So it doesn't try to build things, doesn't talk to binary caches, or any of that. Its sole purpose is to set up a NixOS root filesystem (I just cut & pasted most of the current `nixos-install` logic, amending it where relevant), populate the store on it from a set of closures provided on the command line, and set up the system and channel profile links. As such it's basically the subset of `nixos-install` that works in a Nix builder, minus any commands that might lead to a Nix build (it expects the caller to have built things already and only be passing in pre-existing store paths and closures).

In this world, the new `nixos-install` takes care of dealing with the host store, running any Nix builds that are necessary (to build the system closure, etc.), and then just passes them into `nixos-prepare-root`, then invokes the activation scripts.

This image builder, on the other hand, does the same thing but uses Nix's internal build machinery (mostly just `exportReferencesGraph`) to pre-build the closures that `nixos-prepare-root` uses.

The end result is that we've factored out the "pure" aspects of `nixos-install` (setting up filesystems and the Nix store) from things that assume stuff about the host, and there's no logic duplication between image builders and `nixos-install`. Other nice benefits is that I can get rid of the whole `copy-from-other-stores.pl` substituter machinery in `nixos-install`, as well as the work the current image builder does to amend the builder VM's own store.

Thoughts? I actually think it makes _more_ sense than the current installer, should be more maintainable (i.e., testable in isolation, clearer separation of concerns), and allows for this image builder to work with almost no logic duplication.

Edit: I'm not married to the name `nixos-prepare-root`, and welcome suggestions there too 😄
Edit 2: Also, testing the new image builder, it's quite a bit faster even on KVM-enabled systems. So don't go with me for my sake! It'll make everyone's life more pleasant!
