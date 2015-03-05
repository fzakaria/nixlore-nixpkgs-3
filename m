From: "vito" <vito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: update to 227
Date: Thu, 05 Mar 2015 16:14:50 +0000
Message-ID: <6671.c77393522@nixpkgs.nixlore.dev>
In-Reply-To: <6671@nixpkgs.nixlore.dev>
References: <6671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6671#issuecomment-77393522
X-GitHub-Login: vito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fyi, I ran into a few problems when upgrading the nixpkgs package itself. the feedback loop was slow (rebuilding systemd triggers a bunch of things to rebuild) so I only go so far.

My branch is [here](https://github.com/vito/nixpkgs/commits/systemd-v219).
- Many unrelated packages started failing while being rebuilt, as they couldn't find `-lcap`. Some were fixed by propagating the input, but some weren't. I confess I have no idea what I'm doing there.
- More dependencies are needed for `importd`, which is used by `machinectl pull-X`. I got this partially working, but could not get `pull-dkr` to work as it couldn't validate the `https` certs. May also be true for other things that pull from https URIs.

Unfortunately it looks like I never got to pushing the added dependencies for `importd`; I think it was `bzip2`, `curl`, and a few others. I found them listed in `systemd`'s build scripts somewhere.

Hope this helps.
