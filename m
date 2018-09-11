From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc can't be built on darwin
Date: Tue, 11 Sep 2018 06:42:22 +0000
Message-ID: <18048.c420164755@nixpkgs.nixlore.dev>
In-Reply-To: <18048@nixpkgs.nixlore.dev>
References: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048#issuecomment-420164755
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I found a bug where `AR=$CC -print-program-name=ar` doesn't work correctly as `*-ar` isn't in a `-B` directory or forced at compile-time with `--with-ar`. The latter doesn't exist, and the former isn't expected, so I'd say this is glibc's fault, though GCC could certainly do better too. This normally isn't an issue because the wrong `ar` on Linux is good enough.

2. I think I am running into issues due to case-insensative file systems. They use both `oS` and `os` object prefixes. Lovely.
