From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add a script that "diffs" nix environment generations
Date: Mon, 30 Jan 2017 22:25:53 +0000
Message-ID: <22156.rc98556958@nixpkgs.nixlore.dev>
In-Reply-To: <22156@nixpkgs.nixlore.dev>
References: <22156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22156#discussion_r98556958
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-diff.sh b/maintainers/scripts/nix-diff.sh
> @@ -0,0 +1,71 @@
> +#!/usr/bin/env bash
> +
> +SCRIPT_PATH=$(realpath "${BASH_SOURCE[0]}")

`realpath` isn't available on darwin by default.
