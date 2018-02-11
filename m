From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioconsole: init at 0.1.7
Date: Sun, 11 Feb 2018 17:08:18 +0000
Message-ID: <34853.rc167441769@nixpkgs.nixlore.dev>
In-Reply-To: <34853.patch.600d0afc4f4a@nixpkgs.nixlore.dev>
References: <34853@nixpkgs.nixlore.dev> <34853.patch.600d0afc4f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34853#discussion_r167441769
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioconsole/default.nix b/pkgs/development/python-modules/aioconsole/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  # tests are not included in the version on PyPI
> +  src = fetchzip {
> +    url = "${meta.homepage}/archive/v${version}.zip";
> +    sha256 = "0p12viyngplqds7xkwysfh1nlgrny8hwja2mm2na0wzfxj04fbcd";
> +  };
> +
> +  buildInputs = [ pytest pytest-asyncio pytestcov ];

`checkInputs`

Also, you were building without sandbox and missed `pytestrunner`.
