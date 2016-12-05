From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Mon, 05 Dec 2016 16:26:59 +0000
Message-ID: <14697.c264900765@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-264900765
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I was able to produce a patch that makes glibc look for NSS modules in a specific additional location first, but only if `AT_SECURE` is not set (by checking `__libc_enable_secure`). I tested this by running `getent` vs. `su`.
I'll figure out how to create per-user directories in `/run/nss-modules` and update the patch accordingly, next.
