From: "leenaars" <leenaars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Sun, 18 Feb 2018 21:02:54 +0000
Message-ID: <34161.c366547415@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#issuecomment-366547415
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is in both cases a script that is called which fails on:
/usr/bin/env: bad interpreter: No such file or directory

A little digging reveals that a chrooted system does not have /usr/bin/env by design.
(https://github.com/NixOS/nixpkgs/issues/6227)...

I used patchShebangs to fix the issue.
