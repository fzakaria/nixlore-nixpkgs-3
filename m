From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add a script that "diffs" nix environment generations
Date: Fri, 27 Jan 2017 14:04:25 +0000
Message-ID: <22156.rc98207548@nixpkgs.nixlore.dev>
In-Reply-To: <22156@nixpkgs.nixlore.dev>
References: <22156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22156#discussion_r98207548
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,71 @@
> +#!/usr/bin/env bash

I see other scripts here using `/usr/bin/env bash` but perhaps this should be using a nix-shell shebang?
The 'fetch-kde-qt.sh' script is a good example:

https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/fetch-kde-qt.sh#L1

It also ensures you have whatever dependencies you need, like the coreutils bit you mention.

Since this script uses nix tools already it seems safe to assume nix-shell is available :).
