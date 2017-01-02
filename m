From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builders should use ${stdenv.shell} instead of /bin/sh
Date: Mon, 02 Jan 2017 18:50:49 +0000
Message-ID: <183.c270007865@nixpkgs.nixlore.dev>
In-Reply-To: <183@nixpkgs.nixlore.dev>
References: <183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183#issuecomment-270007865
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `/bin/sh` breaks purity, and there are a few realistic scenarios where it does create annoying problems. POSIX is not relevant here — we provide `/bin/sh` on NixOS because of POSIX, but it is still a good idea not to use it inside builds. #1424 is a problem with `system()` using `/bin/sh`, but any use can trigger a similar problem.
