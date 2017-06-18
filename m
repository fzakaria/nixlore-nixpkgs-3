From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Sun, 18 Jun 2017 11:22:07 +0000
Message-ID: <26600.c309271491@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-309271491
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's been a stdenv rebuild on staging, so more are creeping up:
- [x] libcgroup
- [x] libutemper
- [ ] irods
- [x] firejail
- [x] mailman
- [x] mailutils
- [x] mtr
- [x] netselect
- [x] mcron
- [x] wcslib

There's probably some more, as there was a transient fail of go build, drowning the real failures.  Let me merge master to staging to clear errors that we've fixed already.
