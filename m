From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 16:17:41 +0000
Message-ID: <51230.rc237555324@nixpkgs.nixlore.dev>
In-Reply-To: <51230.patch.9deb75da6c2f@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev> <51230.patch.9deb75da6c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#discussion_r237555324
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nose-randomly/default.nix b/pkgs/development/python-modules/nose-randomly/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [
> +    nose
> +  ];
> +
> +  meta = with lib; {
> +    description = "Nose plugin to randomly order tests and control random.seed";
> +    homepage = https://github.com/adamchainz/nose-randomly;
> +    license = licenses.bsdOriginal;

```suggestion
    license = licenses.bsd3;
```
according to https://github.com/adamchainz/nose-randomly/blob/master/LICENSE
(`bsdOriginal` is actually the old BSD-4-Clause)
