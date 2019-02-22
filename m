From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lektor: 2.3 -> 3.1.3
Date: Fri, 22 Feb 2019 16:33:41 +0000
Message-ID: <55818.rc259416070@nixpkgs.nixlore.dev>
In-Reply-To: <55818.patch.f64be2ef8748@nixpkgs.nixlore.dev>
References: <55818@nixpkgs.nixlore.dev> <55818.patch.f64be2ef8748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55818#discussion_r259416070
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lektor/default.nix b/pkgs/development/python-modules/lektor/default.nix
> @@ -17,19 +21,20 @@
> [...]
> -  src = fetchgit {
> -    url = "https://github.com/lektor/lektor";
> -    rev = "refs/tags/${version}";
> -    sha256 = "1n0ylh1sbpvi9li3g6a7j7m28njfibn10y6s2gayjxwm6fpphqxy";
> +  src = fetchFromGitHub {
> +    owner = "lektor";
> +    repo = "lektor";
> +    rev = "${version}";

```suggestion
    rev = version;
```
