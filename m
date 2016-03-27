From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to install/use a specific package version?
Date: Sun, 27 Mar 2016 23:27:47 +0000
Message-ID: <9682.c202168558@nixpkgs.nixlore.dev>
In-Reply-To: <9682@nixpkgs.nixlore.dev>
References: <9682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-202168558
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some problems with that approach:
- An awful lot of boilerplate just to pin a build to a particular channel (which nearly every `shell.nix` should do, otherwise a nix dev environment suffers the same sort of bitrot as anything else).
- Will cause `nix-shell` to fail to launch if you try to use it offline.
- Is redundant to the channel management that `nix-channel` already does.
- Potentially updating packages every time you run `nix-shell` can result in surprising and costly interruptions. For example, I don't want to wait for updates while I'm in a hurry, and I don't want to spend the bandwidth to download updates when I'm using limited mobile data via my phone.

I would love to be able to do something like `import <channels.nixos-15.09> {}` to pull in whatever expression `nix-channel` has last obtained for that channel name.
