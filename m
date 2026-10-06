From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnxlink: init at 2026.9.0, with its python dependencies
Date: Tue, 06 Oct 2026 07:37:00 +0000
Message-ID: <570735.rc4192716682@nixpkgs.nixlore.dev>
In-Reply-To: <570735.r5425218489@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev> <570735.r5425218489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735#discussion_r4192716682
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261006073700.Vqi2JBVwaBvu1P_YV6K9NWOWRXGSoh8Wd19ulNNgulo@z>

> diff --git a/pkgs/development/python-modules/xlib-hotkeys/default.nix b/pkgs/development/python-modules/xlib-hotkeys/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    hash = "sha256-KRGoZ45OgU5UOMZImTDIrgTXFPzaAN0N/IvHeonW2UU=";
> +  };
> +
> +  # Upstream pins its build backend with `~=` to versions from 2023. Nothing in the build actually
> +  # needs them, and nixpkgs checks build dependencies, so relax them to what is available.
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'requires = ["setuptools~=68.0.0", "wheel~=0.40.0"]' 'requires = ["setuptools"]'

same
