From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv5tel-linux bootstrap tarball SIGILLs
Date: Tue, 06 Mar 2018 18:46:26 +0000
Message-ID: <17988.c370885809@nixpkgs.nixlore.dev>
In-Reply-To: <17988@nixpkgs.nixlore.dev>
References: <17988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17988#issuecomment-370885809
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was built using musl 1.1.11, and bouncing through commit logs shortly thereafter indeed an armv5 atomics/TLS issue was fixed:

https://git.musl-libc.org/cgit/musl/commit/?id=9ee57db8834ee0d9adb1e6a84a75b0818dbfca69

Alignment issue also explains why it seems to work on qemu, which probably (?) doesn't die as badly with unaligned things.  Or maybe it does and that's unrelated :).  Anyway it seems likely you either already saw that commit and that's partly what informed your conclusion above, or that that commit sure seems to address the problem you describe (and has long been included in the musl used by nixpkgs).
