From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_2_2: init at 2.2
Date: Wed, 10 Apr 2019 13:55:09 +0000
Message-ID: <59212.rc273972374@nixpkgs.nixlore.dev>
In-Reply-To: <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
References: <59212@nixpkgs.nixlore.dev> <59212.patch.d2de73f42cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59212#discussion_r273972374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/2_2.nix b/pkgs/development/python-modules/django/2_2.nix
> @@ -0,0 +1,43 @@
> [...]
> +      extension = stdenv.hostPlatform.extensions.sharedLibrary;
> +    })
> +  ];
> +
> +  # patch only $out/bin to avoid problems with starter templates (see #3134)
> +  postFixup = ''
> +    wrapPythonProgramsIn $out/bin "$out $pythonPath"
> +  '';

I don't think this does what the comment says it does. Instead, it wraps a second time creating e.g. `..django-admin-wrapped-wrapped`.
