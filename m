From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Get rid of go 1.13
Date: Tue, 05 May 2020 19:51:20 +0000
Message-ID: <86036.c624270993@nixpkgs.nixlore.dev>
In-Reply-To: <86036@nixpkgs.nixlore.dev>
References: <86036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86036#issuecomment-624270993
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are packages, like https://github.com/NixOS/nixpkgs/pull/86957, which, although they build, won't work on 1.14 (just yet). We should give the developers time to adapt to these changes as long as 1.13 is supported. There's no point in having broken packages in nixpkgs.

From https://golang.org/doc/devel/release.html:
Each major Go release is supported until there are two newer major releases.

From https://golang.org/project/:
Go 1.14 (February 2020)
Go 1.13 (September 2019)

Go release cycle is 6 months so that gives us plenty of time for dropping the support sometime before 20.09, but it was rather hasty to remove it so early before EOS.
