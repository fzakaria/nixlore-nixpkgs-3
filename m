From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Wed, 19 Feb 2020 11:32:02 +0000
Message-ID: <80169.c588176019@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-588176019
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think, by merging this change, we can completely get rid of the `machinectl stop` command, as doing `systemctl stop container@blah` should be enough to shut down the container. 

This is the same issue we're fixing as documented here: https://github.com/systemd/systemd/issues/2770
