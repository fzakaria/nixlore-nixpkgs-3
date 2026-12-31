From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightscout: init at 15.0.9, nixos/nightscout: init
Date: Thu, 31 Dec 2026 11:32:21 +0000
Message-ID: <609765.rc5108732020@nixpkgs.nixlore.dev>
In-Reply-To: <609765.patch.31d298ff55c2@nixpkgs.nixlore.dev>
References: <609765@nixpkgs.nixlore.dev> <609765.patch.31d298ff55c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609765#discussion_r5108732020
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231113221.6JmC22A0kZyL1FFvO5lzOuLNXFZku5R2x4gbvXpQwYc@z>

> diff --git a/pkgs/by-name/ni/nightscout/update.sh b/pkgs/by-name/ni/nightscout/update.sh
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nodejs nix-update git curl jq
> +

```suggestion

set -euo pipefail

```

without this worst case the wrong data could be `rm -rf`'d
