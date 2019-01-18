From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 18 Jan 2019 09:37:58 +0000
Message-ID: <53782.rc248978225@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.e9e7c08ca6b0@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.e9e7c08ca6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r248978225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music-utils/default.nix b/pkgs/development/python-modules/google-music-utils/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  checkInputs = [ pytest ];
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  disabled = !(isPy3k && pythonAtLeast "3.6");

```suggestion
  disabled = !pythonOlder "3.6";
```
