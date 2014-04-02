From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_xf86-video-vmware_=E2=80=94_404_when_building?=
Date: Wed, 02 Apr 2014 13:21:07 +0000
Message-ID: <2099.c39328768@nixpkgs.nixlore.dev>
In-Reply-To: <2099@nixpkgs.nixlore.dev>
References: <2099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2099#issuecomment-39328768
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, was that the issue when I first did master -> feature merge, and then immediately feature -> master merge, so by default the second one was fast-forward, which created a non-standard layout (commit message with "merge master to feature" and switched parent commits contrary to usual conventions)? One can use `--no-ff` to be sure it won't happen.
