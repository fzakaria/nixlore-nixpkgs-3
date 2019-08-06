From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running `nixos-rebuild switch` twice can produce different results due to dependence on current system state
Date: Tue, 06 Aug 2019 11:58:49 +0000
Message-ID: <65803.c518638720@nixpkgs.nixlore.dev>
In-Reply-To: <65803@nixpkgs.nixlore.dev>
References: <65803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65803#issuecomment-518638720
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When installing NixOS on a device for the first time. I usually switch from the nix channel to a local git checkout of nixpkgs. For me at least, this is the best option because:
* It uses concepts and tools which I know and understand: files on a filesystem, git, branches, etc.
* I can make experimental changes to nixpkgs and test them without having to commit and push them anywhere.

So with the current state of affairs, I have to run `nixos-rebuild switch` a couple of times to get from a fresh install to a useable system. I've been experimenting with installing NixOS on a few different devices recently, which probably means I am running into this issue more often than most people might.

> I believe the usual advice is to pin nixpkgs

Do you know if it's possible to use pinning to import a local nixpkgs checkout, thus effectively ignoring `nix.nixPath`, but still using a local nixpkgs?

> If you want true reproducibility, you should manage all impurities on your own.

I think this is basically what I'm trying to do: I'm pointing nixPath at a local checkout so that I can 'manage' it, but as you say, it's a setup problem which happens while transitioning into the managed state.

> I'll change issue type to "question" then. People tried to fix the issue previously but failed #30399

Slightly offtopic: I originally wanted to tag this as a question, but it wouldn't let me.
