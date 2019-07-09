From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django-simple-captcha: init at 0.5.6
Date: Tue, 09 Jul 2019 21:01:08 +0000
Message-ID: <64523.rc301792210@nixpkgs.nixlore.dev>
In-Reply-To: <64523.patch.f35088faf9d4@nixpkgs.nixlore.dev>
References: <64523@nixpkgs.nixlore.dev> <64523.patch.f35088faf9d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64523#discussion_r301792210
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-simple-captcha/default.nix b/pkgs/development/python-modules/django-simple-captcha/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    url = "https://files.pythonhosted.org/packages/4d/46/44aff307e370e873ebb44dd8e9a1bcde10ddd1e55779361a5654d273d939/django-simple-captcha-0.5.6.zip";
> +    sha256 = "02sbbsjlxa445hdfpxj4wmy1ynfj1vj0xblqhs7r05a2pbl3dzfn";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ mock ];
> +  propagatedBuildInputs = [ django django-ranged-response pillow ];

Needs `six` too.
