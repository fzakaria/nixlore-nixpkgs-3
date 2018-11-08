From: "mherzl" <mherzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable: postgresql cannot open postgresql.conf permission denied
Date: Thu, 08 Nov 2018 04:01:30 +0000
Message-ID: <8451.c436865966@nixpkgs.nixlore.dev>
In-Reply-To: <8451@nixpkgs.nixlore.dev>
References: <8451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8451#issuecomment-436865966
X-GitHub-Login: mherzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, the issue was resolved by changing my `system.stateVersion` (described [here](https://nixos.wiki/wiki/PostgreSQL)) from 17.03 to 17.09 in my `/etc/nixos/configuration.nix`.

I had previously upgraded `postgresql` from 9.4 to 9.5+, which involved a careful dump and restore of my data as described [here](https://stackoverflow.com/questions/51688193/how-to-upgrade-postgresql-in-nixos).

I do not know whether the issue for me was the same as it was for the others in this thread. Not sure, but I have an inkling my issue related to postgres' upgrading the default username from `root` to `postgres`; that name change occurred across the versions I updated, and appears to be set by nixos' `system.stateVersion`.
