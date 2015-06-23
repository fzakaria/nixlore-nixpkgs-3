From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Tue, 23 Jun 2015 14:43:36 +0000
Message-ID: <1868.c114530760@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-114530760
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my point of view the issues during builds are more about sandboxing, i.e. connected to our mechanism for chrooting builds (only considering Linux now). I don't see why builds should need to know anything about specific properties of the build system, such as users, etc.

And when we do chroot a build, do we also override `/etc/passwd` and similar with it?
