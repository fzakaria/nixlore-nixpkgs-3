From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sun, 09 Oct 2016 17:57:43 +0000
Message-ID: <19361.rc82527699@nixpkgs.nixlore.dev>
In-Reply-To: <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev> <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#discussion_r82527699
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "gogs";
> +    rev = "v${version}";
> +    sha256 = "151mmd8h5zd4bvafd42nsky0m9gblf5fcpd6jacqcrry1796hxk9";
> +  };
> +
> +  patchPhase = ''
> +    substituteInPlace models/repo.go \
> +      --replace '#!/usr/bin/env %s\n' "#!${bash}/bin/bash\\n#%s\\n"

This doesn't look right, you probably want to use `${coreutils}/bin/env` here
