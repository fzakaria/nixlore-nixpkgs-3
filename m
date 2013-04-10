From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount dependence (setuid?) for sshfs-fuse
Date: Wed, 10 Apr 2013 20:58:03 +0000
Message-ID: <458.c16201734@nixpkgs.nixlore.dev>
In-Reply-To: <458@nixpkgs.nixlore.dev>
References: <458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458#issuecomment-16201734
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the right thing to do here is to make a wrapper for the `sshfs` binary that looks for a suid fuserwrapper (first in `/var/setuid-wrappers/fusermount`, and issues a warning when it can't be found.
