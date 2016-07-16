From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Sat, 16 Jul 2016 02:32:26 +0000
Message-ID: <16730.c233103751@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-233103751
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening as this was reverted by cfc0a54.
prepending title with WIP.

Current state issues:
- When `/etc/fonts` is already present, the new `/etc/fonts` will be created as `/etc/fonts.tmp` breaking fontconfig configuration. Issue #16978
- using `symlinkJoin` for creating the `/etc/font` package make `test.installers.*` fails because `lndir` is not available. Issue #16983
