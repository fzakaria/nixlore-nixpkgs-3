From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Mon, 08 Aug 2016 12:38:59 +0000
Message-ID: <17494.c238223060@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494#issuecomment-238223060
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would be the correct option name. I can push a commit to rename it to that and alias the old name.

@abbradar Good point. Builds are something that would preferably be done in memory, to make them faster and use the disk less, but systems may not have a swap file and therefore come out of memory pretty fast with some builds, which is a more important concern.

On the other hand, I think this would already be an issue when using Nix on most Linux distributions that mount a tmpfs on /tmp; which can mean either that this is already a problem on these distributions and that the path should be changed to /var/tmp (how likely is changing the default path for Nix to break things?), or that it has not been a problem on these distributions and as a consequence that it should not be a problem for NixOS either.

/tmp is the more semantically-correct place for builds, since they do not need to persist for a long time or even through reboots, but it is not ideal for large files.1

1: A good comparison: http://0pointer.de/blog/projects/tmp.html.
