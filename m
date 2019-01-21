From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 17:51:16 +0000
Message-ID: <54425.rc249538257@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249486562@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249486562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249538257
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sshpubkeys/default.nix b/pkgs/development/python-modules/sshpubkeys/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ecdsa
> +    cryptography
> +  ];
> +
> +  # ModuleNotFoundError: No module named 'tests'
> +  doCheck = false;

Tried including that PR as a patch but didn't seem to work, just changed it to use the Github source since the `tests/` directory is there.
