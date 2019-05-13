From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 01:37:30 +0000
Message-ID: <61250.c491648995@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491648995
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed musl seems to be the difference.

I've compiled coretuils `master` at commit `6e97d361b47c981966f0bfef03659c572409bcba` on **Ubuntu**, once with normal gcc and once with `musl-gcc` (`tags/v1.1.22`, had to silence one warning as shown [here](https://bug-coreutils.gnu.narkive.com/q14Ima4F/bug-32762-bug-at-coreutils-compile) for that).

Running `src/date --debug -d 'TZ="America/Edmonton" 2006-04-02 02:30:00'` with each:

* With glibc it prints `date:        normalized time: '(Y-M-D) 2006-04-02 03:30:00'`
* With musl it prints `date:        normalized time: '(Y-M-D) 2006-04-02 01:30:00'`
