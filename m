From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Sun, 18 Dec 2016 20:35:19 +0000
Message-ID: <21150.c267844683@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267844683
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given that our current way of supporting NSS modules can't get full SSSD support (nscd only caches particular types of databases, so you don't get for example automount of shared corporate storages if I understand correctly) -- @edolstra, what do you think of moving to `/run/nss-modules{,-32}`? On one hand, this gives us full support and ABI risks are minimal according to [reply in libc-help](http://sourceware.org/ml/libc-help/2016-12/msg00006.html). On the other hand, the libraries can fail to load because of address space conflicts as evidenced [in another reply](http://sourceware.org/ml/libc-help/2016-12/msg00008.html) and crash the binary they are loaded into (but crashing the daemon is arguably not much better) if written badly.

I personally don't have a strong opinion (arguments on both sides are strong and understandable) but we may want to review that once more in light of new problems.
