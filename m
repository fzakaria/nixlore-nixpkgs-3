From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-maintenance-mode: init at 0.13.1
Date: Tue, 09 Jul 2019 20:39:29 +0000
Message-ID: <64520.rc301783504@nixpkgs.nixlore.dev>
In-Reply-To: <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
References: <64520@nixpkgs.nixlore.dev> <64520.patch.91364bd28b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64520#discussion_r301783504
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-maintenance-mode/default.nix b/pkgs/development/python-modules/django-maintenance-mode/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "16yfw85r6my14vbrf9g2hj5p7ivgjvrd16s9prsjzqj9k8qikch2";
> +  };
> +
> +  doCheck = false;
> +
> +  buildInputs = [ mock ];

Why is this needed? It works (and the tests pass) for me without it (python 2.7 & 3.7).
