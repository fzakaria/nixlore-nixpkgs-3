From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Wed, 12 Feb 2020 05:14:04 +0000
Message-ID: <64922.c585033485@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-585033485
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who hits this, the steps to recover are:

1. set `system.stateVersion = 19.03`
1. `sudo nixos-rebuild switch`
1. remove `system.stateVersion = 19.03`
1. `sudo nixos-rebuild switch`

You should see no more units listed in `systemctl --failed`.

With these instructions available, I'm comfortable marking this issue resolved, but I'll leave it up to others that are watching this issue.
