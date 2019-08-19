From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: enable cgroup accounting
Date: Mon, 19 Aug 2019 14:30:45 +0000
Message-ID: <66922.c522601157@nixpkgs.nixlore.dev>
In-Reply-To: <66922@nixpkgs.nixlore.dev>
References: <66922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66922#issuecomment-522601157
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I verified that cgroup accounting is actually enabled by:

1. build test vm with `[davidak:~/code/nixpkgs]$ nix-build nixos/tests/netdata.nix -A driver`
2. run test vm with `result/bin/nixos-run-vms`
3. login as root (empty password)
4. run `systemd-cgtop` (you should see RAM usage and maybe CPU when any process is doing anything)

![Screenshot from 2019-08-19 16-29-07](https://user-images.githubusercontent.com/91113/63273576-8300cd80-c29e-11e9-8ce7-34a8ada2f099.png)
