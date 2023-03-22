From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for ZFS Systemd Mount generator
Date: Wed, 22 Mar 2023 08:31:29 +0000
Message-ID: <62644.c1479101238@nixpkgs.nixlore.dev>
In-Reply-To: <62644@nixpkgs.nixlore.dev>
References: <62644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62644#issuecomment-1479101238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm maintaining the Alpine, Fedora, RHEL (Alma), Arch Linux and [NixOS Root on ZFS](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) guides.  The systemd mount point generator causes a lot of headaches.  Use legacy mount point with `fileSystems` if possible.

- It depends on zed to generate entries in `/etc/zfs/*`.  Especially with NixOS, we want the system root to be empty and stateless, and the generater would not work in this case.
- It is generated from ZFS dataset properties.  Ideally, all system configuration should be only managed by NixOS.  There should not be such surprises as "oh, I forgot I configured this mount point with ZFS, not NixOS".
- Especially with Root on ZFS, it depends on systemd and can not handle mounting important system mount points such as `/var/lib` correctly.
