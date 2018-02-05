From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fstab "user" and "users" options need setuid mount/umount commands
Date: Mon, 05 Feb 2018 04:54:15 +0000
Message-ID: <9848.c362981382@nixpkgs.nixlore.dev>
In-Reply-To: <9848@nixpkgs.nixlore.dev>
References: <9848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9848#issuecomment-362981382
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that in case of CIFS (Windows) mounts there has to be a wrapper for `mount.cifs` as well:
```
"mount.cifs".source = "${pkgs.cifs-utils}/bin/mount.cifs";
```
