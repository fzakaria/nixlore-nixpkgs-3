From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_tinyconfig: fix kernel builder no modules build path
Date: Wed, 23 Dec 2026 13:59:39 +0000
Message-ID: <606403.c7995353657@nixpkgs.nixlore.dev>
In-Reply-To: <606403@nixpkgs.nixlore.dev>
References: <606403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606403#issuecomment-7995353657
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223135939.Od4K7zTzyDiVoUr7xPRNwnQ87nJu5cV9uyVluYDuhvo@z>

`isModular` is `true` because `config.CONFIG_MODULES` is hardcoded in `generic.nix`:
https://github.com/NixOS/nixpkgs/blob/06942909ffb785d12594a68cc4f8529b9669b83d/pkgs/os-specific/linux/kernel/generic.nix#L295
#587564 makes it read from `structuredExtraConfig` and should fix the issue described.
