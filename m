From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asana: 0.7.0 -> 0.7.1
Date: Mon, 06 Aug 2018 19:37:53 +0000
Message-ID: <44561.rc208005731@nixpkgs.nixlore.dev>
In-Reply-To: <44561.patch.ca8e16717591@nixpkgs.nixlore.dev>
References: <44561@nixpkgs.nixlore.dev> <44561.patch.ca8e16717591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44561#discussion_r208005731
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asana/default.nix b/pkgs/development/python-modules/asana/default.nix
> @@ -4,22 +4,23 @@
> [...]
>    };
>  
>    checkInputs = [ pytest responses ];
>    propagatedBuildInputs = [ requests requests_oauthlib six ];
>  
> -  patchPhase = ''
> +  postPatch = ''
>      echo > requirements.txt

Is this line still needed?
