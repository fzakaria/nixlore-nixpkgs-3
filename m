From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gam: 7.43.04 -> 7.57.03
Date: Fri, 01 Jan 2027 14:27:47 +0000
Message-ID: <606632.rc5117058839@nixpkgs.nixlore.dev>
In-Reply-To: <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
References: <606632@nixpkgs.nixlore.dev> <606632.patch.88ae4be5dcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606632#discussion_r5117058839
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
> @@ -5,36 +5,59 @@
> [...]
> +      --replace-fail "import base64" $'import base64\nimport certifi' \
> +      --replace-fail "os.path.join(GM.Globals[GM.GAM_PATH], GC.FN_CACERTS_PEM)" "certifi.where()" \
> +      --replace-fail "os.path.join(homePath, '.gam')" \
> +        "os.path.join(os.environ.get('XDG_CONFIG_HOME') or os.path.join(homePath, '.config'), 'gam')" \
> +      --replace-fail "os.path.join(GM.Globals[GM.GAM_CFG_PATH], 'gamcache')" \
> +        "os.path.join(os.environ.get('XDG_CACHE_HOME') or os.path.join(homePath, '.cache'), 'gam')" \
> +      --replace-fail "os.path.join(homePath, 'Downloads')" \
> +        "os.environ.get('XDG_DOWNLOAD_DIR') or os.path.join(homePath, 'Downloads')"

Can we upstream this change?
