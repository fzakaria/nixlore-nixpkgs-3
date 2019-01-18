From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 09:39:19 +0000
Message-ID: <53782.rc248978603@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248978603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music/default.nix b/pkgs/development/python-modules/google-music/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    requests_oauthlib
> +    tenacity
> +  ];
> +
> +  # No tests
> +  doCheck = false;
> +
> +  disabled = !(isPy3k && pythonAtLeast "3.6");

```suggestion
  disabled = pythonOlder "3.6";
```
