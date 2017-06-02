From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: 1.15.0 -> 1.17.0
Date: Fri, 02 Jun 2017 11:43:01 +0000
Message-ID: <26275.c305763585@nixpkgs.nixlore.dev>
In-Reply-To: <26275@nixpkgs.nixlore.dev>
References: <26275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26275#issuecomment-305763585
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this breaks the build of firefox due to the upgrade to cargo 0.18. To fix the build, we will likely need this patch (taken from Arch Linux, which took it from Firefox trunk):

https://git.archlinux.org/svntogit/packages.git/plain/trunk/0001-Bug-1338655-Don-t-try-to-build-mp4parse-bindings.-r-.patch?h=packages/firefox

References:
* https://bugs.archlinux.org/task/53890
* https://bugzilla.mozilla.org/show_bug.cgi?id=1338655
