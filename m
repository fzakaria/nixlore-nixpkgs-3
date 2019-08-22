From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update FOSS EDA tools again
Date: Thu, 22 Aug 2019 02:00:29 +0000
Message-ID: <67022.c523715441@nixpkgs.nixlore.dev>
In-Reply-To: <67022@nixpkgs.nixlore.dev>
References: <67022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67022#issuecomment-523715441
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: looks like `libftdi` should work fine on Darwin and it looks like the build succeeded! Bad news: pypy does not work. :( But it looks like that's the last broken dependency for icestorm on Darwin.

We might just want to change the icestorm pypy conditional for now to be `usePyPy ? (stdenv.isx86_64 && !stdenv.isDarwin)`, which should unblock this. Personally, I'd prefer to do this rather than add PyPy for macOSX in this PR, mainly because getting it working is more important than it being extremely fast to build, and we can always tidy that up later on.
