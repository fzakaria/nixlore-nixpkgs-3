From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gogs: init at v0.9.97
Date: Sun, 09 Oct 2016 18:02:33 +0000
Message-ID: <19361.rc82527781@nixpkgs.nixlore.dev>
In-Reply-To: <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
References: <19361@nixpkgs.nixlore.dev> <19361.patch.3a1da126a172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19361#discussion_r82527781
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace '#!/usr/bin/env %s\n' "#!${bash}/bin/bash\\n#%s\\n"
> +  ''; # replace shebang and ignore first argument (SCRIPT_TYPE in configuration) in TPL_UPDATE_HOOK
> +
> +  buildInputs = [ makeWrapper ]
> +  #  ++ stdenv.lib.optional pamSupport pam
> +  ;
> +
> +  buildFlags = "-tags"

`buildFlags` should be a list if you specify multiple arguments, then you don't have to worry about the space prefix.
