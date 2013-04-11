From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount dependence (setuid?) for sshfs-fuse
Date: Thu, 11 Apr 2013 07:10:52 +0000
Message-ID: <458.c16219877@nixpkgs.nixlore.dev>
In-Reply-To: <458@nixpkgs.nixlore.dev>
References: <458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458#issuecomment-16219877
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Apr 10, 2013 at 01:58:04PM -0700, jcumming wrote:

> I think the right thing to do here is to make a wrapper for the `sshfs` binary that looks for a suid fuserwrapper (first in `/var/setuid-wrappers/fusermount`, and issues a warning when it can't be found. 

That binary will be found in any default nixos. But fuse won't be available.

What about adding fuse by default in nixos?
