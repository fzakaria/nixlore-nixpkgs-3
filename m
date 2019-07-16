From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: backport fix for pyc race condition, part 2
Date: Tue, 16 Jul 2019 19:15:30 +0000
Message-ID: <64900.c511948780@nixpkgs.nixlore.dev>
In-Reply-To: <64900@nixpkgs.nixlore.dev>
References: <64900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64900#issuecomment-511948780
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I did [tell](https://github.com/NixOS/nixpkgs/pull/64716#issuecomment-511217457) you that I pushed it, but its easy to miss :woman_shrugging: 

Anyway, we definitely have to be a little more careful here than with https://github.com/NixOS/nixpkgs/pull/64067, since its's C, malloc/free is involved and there is no other-distro precedent.
