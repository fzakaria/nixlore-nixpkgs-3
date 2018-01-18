From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of linuxPackages.perf
Date: Thu, 18 Jan 2018 19:20:57 +0000
Message-ID: <34017.c358753366@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017#issuecomment-358753366
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely enough, this appears to be [a kernel bug](https://www.spinics.net/lists/kernel/msg2417895.html) that is triggered when the `ARCH` flag is used (even if you are not cross compiling). Applying the linked patch fixes it for me. The issue doesn't exist in 4.4 because the problematic file was not yet created and it was fixed sometime after 4.9 due to some reorganization of headers.

We can either apply the patch or exclude the `ARCH` flag from `makeFlags` on 4.9 (which I think would break cross compiling).
