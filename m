From: "palmeida" <palmeida@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/os-release is an absolute symlink but should be a relative one for e.g. systemd-nspawn
Date: Sun, 18 Feb 2018 18:53:29 +0000
Message-ID: <28833.c366537990@nixpkgs.nixlore.dev>
In-Reply-To: <28833@nixpkgs.nixlore.dev>
References: <28833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28833#issuecomment-366537990
X-GitHub-Login: palmeida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's another use case for this. os-prober can use different methods to detect Linux OSes in other partitions, and if it had access to os-release it would be easier to fill in the parameters it needs (short name and long name, which usually includes the version).

In particular, the Debian default installation of os-prober looks for os-release only after looking at other files in /lib , so a custom entry would still be needed for NixOS, but that custom entry would be easier to write and more robust if we could access os-release, in a standard location, from os-prober (it's possible to look for os-release in /nix/store, of course, but not as nice).
