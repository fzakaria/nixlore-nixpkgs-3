From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.releases: init at 1.6.1
Date: Sun, 16 Jun 2019 20:34:35 +0000
Message-ID: <63237.rc294099234@nixpkgs.nixlore.dev>
In-Reply-To: <63237.rc294099017@nixpkgs.nixlore.dev>
References: <63237@nixpkgs.nixlore.dev> <63237.rc294099017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63237#discussion_r294099234
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # Use compatible sphinx versions
> +  prePatch = ''
> +    substituteInPlace setup.py \
> +      --replace "sphinx>=1.3,<1.8" "sphinx ~= 1.3"
> +  '';
> +
> +  # Tests excluded from sdist packagen

I thought that was less preferable due to the automated update bot will only look at pypi metadata.

If you want me to change, i can.
