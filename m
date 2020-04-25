From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk does not run
Date: Sat, 25 Apr 2020 13:53:15 +0000
Message-ID: <86003.c619383029@nixpkgs.nixlore.dev>
In-Reply-To: <86003@nixpkgs.nixlore.dev>
References: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-619383029
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report! I'm not the maintainer of the git package, but still I quickly looked into it.

Unfortunately I cannot reproduce this. Could you paste the contents of your `~/.config/git/gitk`? I have the impression that as `uicolor`, somehow a font (Vera) was sent instead of a proper color. (For instance, in my (auto-generated) config file, `grey85` is given as `uicolor`.

I also have a question to the experts of my own: I tried to obtain exactly the version of gitk used by @anm, by `nix-shell -I nixpkgs=https://releases.nixos.org/nixos/19.09/nixos-19.09.2426.9237a09d8ed/nixexprs.tar.xz -p gitFull`. However that way I still get a slightly newer version of gitk (2.23.2 instead of 2.23.1). Do you know why?
