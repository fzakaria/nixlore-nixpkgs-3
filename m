From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Fri, 22 May 2020 22:24:31 +0000
Message-ID: <78451.rc429477957@nixpkgs.nixlore.dev>
In-Reply-To: <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.patch.5458f54a8301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r429477957
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "operator-framework";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0q360vzqpxjglv6mh427lz4wvqby1sh7gcv04c0ai6ln392sj319";
> +  };
> +
> +  modSha256 = "0mspbnw41c6r3p7kaafza1v10zi4jv0vrnzxwpyh7pkmx150xgvd";

Sorry for not noticing this before. But since #86376 , you should:

1. Rebase to master.
2. Switch to `vendorModSha256`.
