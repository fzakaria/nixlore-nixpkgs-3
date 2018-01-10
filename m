From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Wed, 10 Jan 2018 20:54:48 +0000
Message-ID: <1434.c356733597@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-356733597
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any hope in getting rid of /bin/sh? I see several old and closed issues on this subject,
 but no agreed upon solution yet.

Background: I wanted to set up some reproducible builds and got into trouble when running libfaketime + perl because it invokes host /bin/sh. The build crashed. I'm looking into using `proot -b $(command -v sh):/bin/sh buildscript` as workaround.
