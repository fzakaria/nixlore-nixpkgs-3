From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Sat, 27 Dec 2014 08:11:58 +0000
Message-ID: <5466.c68172176@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68172176
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wmertens: Michael's proposal was to first check $MODULE_DIR, then check /lib/modules and lastly /run/current-system/... (and pick the first one that exists). My thinking is that the way this discussion is going ($MODULE_DIR is a security issue), there is no use for $MODULE_DIR anymore.

MODULE_DIR passing through sudo is a security issue.

MODULE_DIR set by a system administrator may be a convenient tool when 
your current-system and booted-system have different kernels, but 
booted-system lacks some out-of-tree module packages that were added in
an intermediate configuration.
