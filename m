From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluidasserts: init at 20.1.22554
Date: Thu, 16 Jan 2020 13:21:08 +0000
Message-ID: <77787.rc367412486@nixpkgs.nixlore.dev>
In-Reply-To: <77787.rc367253483@nixpkgs.nixlore.dev>
References: <77787@nixpkgs.nixlore.dev> <77787.rc367253483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77787#discussion_r367412486
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +      --replace 'tlslite-ng==0.8.0-alpha29' 'tlslite-ng==0.7.5' \
> +      --replace 'boto3==1.10.17' 'boto3==1.10.1' \
> +      --replace 'cfn-flip==1.2.2' 'cfn-flip==1.1.0.post1' \
> +
> +    # Functionality that will be not present for the momment
> +    #   but that we'll work to add in the future
> +    substituteInPlace ./setup.py \
> +      --replace "'azure==4.0.0'," "" \

I'll give it a look, for the moment I think we are find without that little sub-portion of fluidasserts
https://gitlab.com/fluidattacks/asserts/issues/872
