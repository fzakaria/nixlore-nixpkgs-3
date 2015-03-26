From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make a configuration management tool based on Nix to manage User Profiles.
Date: Thu, 26 Mar 2015 20:07:54 +0000
Message-ID: <4594.c86694709@nixpkgs.nixlore.dev>
In-Reply-To: <4594@nixpkgs.nixlore.dev>
References: <4594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4594#issuecomment-86694709
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently doing some clean-up on NixOS, mostly as a way to try a way to include similar work as this one in NixOS (such as within extraUsers).

So far you can already use this branch, but the commands might be a bit raw as you would have to basically type manually what is done by nixos-rebuild — without the nix update.

I will have to get back to it, and think more on how to make a command line tool which is both similar to `nix-env` and also compatible with the module system.  The idea would be to have something like:

```
$ nixup extend config ssh.authorizedKeys ./id.pub
```
