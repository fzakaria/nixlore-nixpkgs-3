From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: make systemd-nspawn work out of the box on a NixOS root filesystem
Date: Tue, 16 Oct 2018 12:01:19 +0000
Message-ID: <35364.c430210403@nixpkgs.nixlore.dev>
In-Reply-To: <35364@nixpkgs.nixlore.dev>
References: <35364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35364#issuecomment-430210403
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer relative symlinks as well, and tried that route first, even without realizing the implications for the upgrade process. I found no way to create relative symlinks though within NixOS, and therefore used the existing ways to get a copy.

@edolstra you're suggesting to make *all* symlinks in /etc relative, if I understand you correctly?
That would solve `/etc/os-release` problem as well, and also make the other files in `/etc` easily readable when looking at the filesystem from outside (parallel installation, live cd, …)
If no one can think of problems with having relative symlinks in `etc`, I'll adjust `nixos/modules/system/etc/make-etc.sh` to count the slashes in `$target` and prepend that number + 1 of `../` to `$source` or something like that.
