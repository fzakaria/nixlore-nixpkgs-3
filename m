From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: local profile handling fixed
Date: Fri, 27 Mar 2020 11:36:05 +0000
Message-ID: <77524.c604953426@nixpkgs.nixlore.dev>
In-Reply-To: <77524@nixpkgs.nixlore.dev>
References: <77524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77524#issuecomment-604953426
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaah, damn, I didn't even realize that this piece of code handling `~/.config/firejail` is there :/ Wanted to put my local customizations into `/etc/firejail` as they seem easier to manage this way. No idea how to easily make both of these folders work in parallel, patching `firejail` in the NixOS build seems a bit over the top, would rather push it to the `firejail` upstream if anything but not sure that I can justify it.

What do you think?

We can also try duplicating each `include .*.local` line so that it tries bots `/etc/firejail` as well as the relative path (which will end up looking in `~/.config/firejail`). The disadvantage is that when you will be adding your own includes you will still need to be specific.
