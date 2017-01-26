From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `zfs-mount.service` doesn't have the correct dependencies
Date: Thu, 26 Jan 2017 10:04:12 +0000
Message-ID: <21929.c275350882@nixpkgs.nixlore.dev>
In-Reply-To: <21929@nixpkgs.nixlore.dev>
References: <21929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21929#issuecomment-275350882
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running unstable branch and confirm, that it fixed my problems with services starting before ZFS pool was mounted.
Especially _syncthing_ was problematic, because - if directories doesn't exist - it creates them on start, which forbids ZFS from mounting the pool.
