From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix cross build on mingw by using autoconf patch
Date: Mon, 16 Nov 2015 15:04:06 +0000
Message-ID: <10820.c157060513@nixpkgs.nixlore.dev>
In-Reply-To: <10820@nixpkgs.nixlore.dev>
References: <10820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10820#issuecomment-157060513
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you're correct in that it only overrides those phases. The problem is this line:

https://github.com/NixOS/nixpkgs/blob/0ceda11/pkgs/tools/compression/bzip2/builder.sh#L7

and Makefile-libbz2_so is completely broken on cross targets. Other cross builds (such as on Fedora) use the autoconf patch to get their cross build running, see for instance: http://pkgs.fedoraproject.org/cgit/mingw-bzip2.git/tree/mingw-bzip2.spec#n19 so I'm following what appears to be best practice concerning cross builds of bzip2.

It entered my mind to use the autoconf patch on all targets (both native and cross) and to chuck out the old method, but of course that will cause a mass rebuild as a lot of stuff depends on this package. But if it is felt that this is better, I can rework the patch along those lines. I'm open to other suggestions too to make bzip2 work on cross targets.
