From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Sun, 12 Jul 2020 17:00:42 +0000
Message-ID: <66856.c657249397@nixpkgs.nixlore.dev>
In-Reply-To: <66856@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#issuecomment-657249397
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did some further debugging, and got things to work :tada: Also, the new `lvmSystemdGenerator` test needed some tweaking after it succeeded.

It's probably best to break this down into two PRs - one incorporating all the lvm fixes (including the possibilities to build a smaller variant of it), and then a second one using such a smaller lvm package to bootstrap systemd's libdevmapper for its cryptsetup support.
