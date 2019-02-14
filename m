From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow using LLVM for cross compilation toolchain
Date: Thu, 14 Feb 2019 20:59:13 +0000
Message-ID: <55750.r203964678@nixpkgs.nixlore.dev>
In-Reply-To: <55750@nixpkgs.nixlore.dev>
References: <55750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55750#pullrequestreview-203964678
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally looks very good! I haven't been able to look at it more hands-on so as to help catch some more subtle problems, sorry.  Offhand I remember something like if we don't specify `--gcc-toolchain` and clang was built with gcc, it will try to find the path of the compiler that built it-- which can cause some painfully subtle problems re:staging if that's not what you expect.  I'm not sure what the behavior is with recent clang, and haven't really dug into this for a while :).   Will be looking into this again "soon" but not sure when that'll be so nevermind that :).  Exciting!!
