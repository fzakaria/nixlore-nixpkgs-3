From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace /usr/bin/env with env-friendly
Date: Tue, 19 Jan 2016 16:43:00 +0000
Message-ID: <12474.c172912054@nixpkgs.nixlore.dev>
In-Reply-To: <12474@nixpkgs.nixlore.dev>
References: <12474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12474#issuecomment-172912054
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been looking through the `configuration.nix` man page trying to find the option that determines where `/bin/sh` symlinks to, but I cannot find any. That's quite puzzling, because I could have sworn that I have added that option personally a while ago. Either my memory betrays me or that option has been removed. Duh! Anyway, my thoughts on this issue so far are:

1) No code in NixOS should use `/usr/bin/env`. This implies that 

2) no code in Nixpkgs uses `/usr/bin/env` either, and we kind-of know that it doesn't because that path doesn't exist in chroot environments that build Nixpkgs.

3) The contents / existence of the path `/usr/bin/env` on NixOS machines should be configurable via `configuration.nix`.

This particular pull request simply replaces the current `/usr/bin/env` symlink with something else, and I see no advantage in doing that, therefore I'd say :-1: on this patch in its current form.
