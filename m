From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 29 Apr 2015 04:02:44 +0000
Message-ID: <7370.c97297761@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-97297761
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple questions:

When rebooting and/or rerunning the **fetch-ec2-data** service, what should the behavior be?
- We probably don't want to clobber the user's `/root/.nix-channels`. I think we should probably check if the file exists, and only write to it once.
- I suppose overwriting `/etc/nixos/amazon-init.nix` shouldn't be a problem, though.
- Do we want to ensure that the `nixos-rebuild switch` only runs once? If so, how should we implement that - should we just check the existence of a file? (e.g. `/root/.ec2-init-finished`)
