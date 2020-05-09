From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot find `~/.config/nixpkgs/config.nix` by following the documentation in `python.section.md`
Date: Sat, 09 May 2020 15:39:23 +0000
Message-ID: <87094.c626194185@nixpkgs.nixlore.dev>
In-Reply-To: <87094@nixpkgs.nixlore.dev>
References: <87094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87094#issuecomment-626194185
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to be mixing up two sections.

In `15.17.1.1.2.1. Environment defined in separate .nix file` you define an environment in *some* file, in this case `build.nix`, and install it.

In `15.17.1.1.2.2. Environment defined in ~/.config/nixpkgs/config.nix` you choose to add that environment to `~/.config/nixpkgs/config.nix`, in which case you won't need to point to the file to install it.

There are different way to install, maybe too many.

> `Environment defined in ~/.config/nixpkgs/config.nix`
> Such file does not exist in my system.

This purpose of this file is briefly explained in Chapter 2, but definitely deserves a clear section of its own.

To clarify, the file does not exist by default. You can add it, and then Nixpkgs will impurely pick it up.
