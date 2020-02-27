From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Thu, 27 Feb 2020 16:21:59 +0000
Message-ID: <66552.c592047178@nixpkgs.nixlore.dev>
In-Reply-To: <66552@nixpkgs.nixlore.dev>
References: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552#issuecomment-592047178
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be a good idea to use a larger value for the timeout, to ensure builds are not failing due to the timeout even on slower platforms. Debian used 78: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=794892.

We can probably import the bash code from https://salsa.debian.org/debian/autogen/-/blob/master/pkg/libopts/mklibsrc.sh#L130-140 for the tar issue.
