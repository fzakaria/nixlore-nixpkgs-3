From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc: purity problems with `/bin/sh` used to implement `system(3)`
Date: Thu, 23 Oct 2014 10:26:09 +0000
Message-ID: <1424.c60219579@nixpkgs.nixlore.dev>
In-Reply-To: <1424@nixpkgs.nixlore.dev>
References: <1424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60219579
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so a glibc that includes bash seems to be the cleanest.

Then to optimize disk space and memory page reuse, `glibc` should include
the current `bashInteractive` and `bashInteractive` should just be `glibc`.

So on Darwin, we're not using glibc and therefore they would stay separate,
right?
