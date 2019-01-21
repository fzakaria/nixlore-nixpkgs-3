From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 17:26:21 +0000
Message-ID: <54425.rc249531861@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249486562@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249486562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249531861
X-GitHub-Login: dotlambda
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

I must have been blind. That's simply because the tests/ directory is missing. See https://github.com/ojarva/python-sshpubkeys/pull/58.
