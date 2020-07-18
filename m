From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add local modifications to firejail profiles without modifying the derivation
Date: Sat, 18 Jul 2020 21:49:23 +0000
Message-ID: <39757.c660547377@nixpkgs.nixlore.dev>
In-Reply-To: <39757@nixpkgs.nixlore.dev>
References: <39757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39757#issuecomment-660547377
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding using `/etc` seems to be fixed since [this commit](https://github.com/NixOS/nixpkgs/commit/0778f0aee6d703b68a2b1ea0ffe1c4c81b6f4a1c), however this means the '*.local' profile paths are now hardcoded to /etc, and the ones in `~/.config/firejail/*.local` are thus ignored.

This seems to deviate from the behavior described [in firejail wiki](https://github.com/netblue30/firejail/wiki/Creating-Profiles):

> Therefore the easiest way to add one or more commands to a profile, is to create a .local file in ~/.config/firejail/ and write the new commands to it.

By hardcoding to `/etc` we are thus breaking the upstream behavior.

Maybe the correct thing to do would be to leave the `.local` includes without a prefix path at all? Just the file name?
