From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cloudflare: init at 2.6.5
Date: Wed, 22 Apr 2020 18:15:46 +0000
Message-ID: <85773.rc413210548@nixpkgs.nixlore.dev>
In-Reply-To: <85773.patch.573b8883ad56@nixpkgs.nixlore.dev>
References: <85773@nixpkgs.nixlore.dev> <85773.patch.573b8883ad56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85773#discussion_r413210548
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloudflare/default.nix b/pkgs/development/python-modules/cloudflare/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    requests
> +    future
> +    pyyaml
> +    jsonlines
> +  ];
> +
> +  # no tests associated with package
> +  doCheck = false;

ensure it's not trivially broken
```suggestion
  doCheck = false;
  pythonImportsCheck = [ "CloudFlare" ];
```
