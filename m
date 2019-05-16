From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: Fix build with pkgsMusl.
Date: Thu, 16 May 2019 00:41:05 +0000
Message-ID: <61574.r238133610@nixpkgs.nixlore.dev>
In-Reply-To: <61574@nixpkgs.nixlore.dev>
References: <61574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61574#pullrequestreview-238133610
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

One question, otherwise LGTM.

This command built fine, and seems to make musl-linked binaries:
```
nix build '(with import (builtins.fetchTarball { url = "https://github.com/nh2/nixpkgs/archive/linxu-audit-fix-musl-build.tar.gz"; }) {}; pkgsMusl.audit)'
```

I checked that `auditctl --help` worked but not much else.

Reviewed-by: endgame <endgame@users.noreply.github.com>
