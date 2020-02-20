From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.googletrans: init at 2.4.0
Date: Thu, 20 Feb 2020 17:31:01 +0000
Message-ID: <80430.rc382149329@nixpkgs.nixlore.dev>
In-Reply-To: <80430.patch.495300fe0b60@nixpkgs.nixlore.dev>
References: <80430@nixpkgs.nixlore.dev> <80430.patch.495300fe0b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80430#discussion_r382149329
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/googletrans/default.nix b/pkgs/development/python-modules/googletrans/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  checkInputs = [ pytest coveralls ];
> +
> +  checkPhase = ''

```suggestion
  # majority of tests just try to ping endpoint
  doCheck = false;
  checkPhase = ''
```
