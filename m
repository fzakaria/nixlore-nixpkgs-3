From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cyrus-sasl doesnt cross compile
Date: Sun, 18 Nov 2018 04:37:50 +0000
Message-ID: <50539.c439667214@nixpkgs.nixlore.dev>
In-Reply-To: <50539@nixpkgs.nixlore.dev>
References: <50539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50539#issuecomment-439667214
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following fixes the makemd5 problem yet still has got other problems even after ```./configure $configureFlags --with-saslauthd=no```

[cyrus-sasl-makemd5-fix.patch.gz](https://github.com/NixOS/nixpkgs/files/2592510/cyrus-sasl-makemd5-fix.patch.gz)

This patch tries to fix Makefile.am but autoreconf -ivf fails miserably (bitrot?). Maybe its better to fix Makefile.in directly also.
