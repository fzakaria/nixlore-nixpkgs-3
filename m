From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Mon, 21 Jan 2019 22:34:44 +0000
Message-ID: <54425.rc249594823@nixpkgs.nixlore.dev>
In-Reply-To: <54425.patch.4adaa3c31383@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.patch.4adaa3c31383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249594823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atpublic/default.nix b/pkgs/development/python-modules/atpublic/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +    pytest --pyargs public
> +    runHook postCheck

You don't need to include the hooks as none are specified anyway.
