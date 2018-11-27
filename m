From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Tue, 27 Nov 2018 18:01:55 +0000
Message-ID: <44086.rc236780665@nixpkgs.nixlore.dev>
In-Reply-To: <44086.rc236716804@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.rc236716804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r236780665
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-filter/default.nix b/pkgs/development/python-modules/django-filter/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mkgi0xn2c1yxa9rs4sjnpnzhcjw1qr50ysn422ifl8il70lnkkg";
> +  };
> +
> +  checkInputs = [ django django-crispy-forms djangorestframework mock pytz ];
> +
> +  checkPhase = "python runtests.py";

Done. But isn't this equivalent, as the same `python` is already an input to the derivation?
