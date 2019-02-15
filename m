From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to auto-mount drive as user, not root?
Date: Fri, 15 Feb 2019 09:10:59 +0000
Message-ID: <55807.c463962828@nixpkgs.nixlore.dev>
In-Reply-To: <55807@nixpkgs.nixlore.dev>
References: <55807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55807#issuecomment-463962828
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next to `device`, try `options = ["uid=1000", "gid=1000", "dmask=007", "fmask=117"];` with your desired uid and gid.
> 
> Everything is mounted as root (Linux works this way because it would be insecure otherwise); you're running into something specific to NTFS/FAT32 partitions, which do not have uid/gid owners attached to files. The mount options I listed set a non-root owner for everything; the fmask is a convenience for not having everything be executable.

Awesome. thank you. I just had a thought: is there a user-specific .nix file I can specify this information in? It would make sense to have a user-level configuration file like `/home/myusername/userconfig.nix`
