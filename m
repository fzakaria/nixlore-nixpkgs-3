From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_xf86-video-vmware_=E2=80=94_404_when_building?=
Date: Wed, 02 Apr 2014 10:38:23 +0000
Message-ID: <2099.c39315140@nixpkgs.nixlore.dev>
In-Reply-To: <2099@nixpkgs.nixlore.dev>
References: <2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2099#issuecomment-39315140
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a possible quick fix for today, you can set hardware.opengl.videoDrivers to a list of strings referring to what drivers you need, and exclude "vmware".

It appears that Arch dropped that patch when they upgraded the driver to 13.0.2 about 5 days ago. So possible solutions are to follow them in the upgrade, or change the URL to the following, which refers to an individual commit rather than whatever's on trunk:

https://projects.archlinux.org/svntogit/packages.git/plain/trunk/xatracker-v2-fixes.patch?h=packages/xf86-video-vmware&id=583d1e443c63d29a3c9ee32a94cb729cccd94364
