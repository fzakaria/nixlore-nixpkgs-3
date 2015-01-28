From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 28 Jan 2015 11:56:09 +0000
Message-ID: <4998.c71823465@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-71823465
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wmertens There is a third possibility, namely "do nothing", which is a perfectly valid choice given that the /bin/sh issue has never bothered me all that much.

Well, having spurious chroot build failures at Hydra on glibc updates
seems to be a real problem...

> A fourth possibility that I experimented with is to have Glibc refer to a statically linked bash. This doesn't require any special tricks, but has the downside that our bootstrap tools will have to be updated (since they don't contain static libraries).
