From: "klao" <klao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 21 May 2014 14:46:17 +0000
Message-ID: <2447.c43763637@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43763637
X-GitHub-Login: klao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, compromises...

Most of the compromise proposals suggest building glibc that looks for zoneinfo data in a fixed location. But, before looking at it in more details I'd like to address the argument that came up against it:

> Creating a symlink like /var/nix/zoneinfo doesn't seem easier than setting $TZDIR to /usr/share/zoneinfo on those systems. The latter is something we could even do from Nix's profile.sh. _(this talks about Nix on non-NixOS systems)_

This is simply false. The symlink has to be created only once. Even if there is no support for creating it whatsoever, I can create it manually right after installing Nix (and I use scripts to install Nix anyways). On the other hand, there is simply no reliable way to "set an environment variable" on linux. Yeah, I can set it for login shells, but what about `cron`, `at`, `su`, `sudo`, system services, or simply running a program remotely via `ssh`? Let's not even talk about people who don't use `bash` as their shells... :wink:

With this out of the way, we can build `glibc` with `zonedir` config variable set to something fixed, and have NixOS create appropriate symlink there. Then no further meddling with `$TZDIR` is necessary; it will be exactly how traditional distributions handle this issue.

There are several possibilities as to what this fixed location should be:
1. `/etc/zoneinfo`. Advantage: it's already set up on NixOS. Disadvantage: it wouldn't work well on non-NixOS.
2. `/nix/var/zoneinfo` or anything under `/nix/var`. Advantage: works much better on non-NixOS; eventually, there can be some official way to handle it, eg. in official install scripts. Disadvantage: requires changes for NixOS.
3. `/usr/share/zoneinfo`. Advantage: works perfectly on non-NixOS.  Disadvantage: non-orthodox. I'm afraid of being excommunicated just for suggesting it. :sweat_smile:

So, if the original proposal fails (and it very much looks that way), then I'd like to propose implementing the number 2. Can I have some opinions on whether that would be acceptable? Or should I send a separate pull request for that?
