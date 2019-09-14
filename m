From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /dev/fuse permissions are too restrictive
Date: Sat, 14 Sep 2019 14:53:41 +0000
Message-ID: <68792.c531485929@nixpkgs.nixlore.dev>
In-Reply-To: <68792@nixpkgs.nixlore.dev>
References: <68792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68792#issuecomment-531485929
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further testing, I found that reverting d9b1256f9328e43aacf741ca5b8887ffbe578a21 fixes the issue. I'm guessing that this new file https://github.com/systemd/systemd/blob/master/tmpfiles.d/static-nodes-permissions.conf.in needs to be installed somewhere.

CCing maintainers of systemd: @edolstra  @andir
