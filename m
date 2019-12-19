From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.m3u8: init at 0.5.2
Date: Thu, 19 Dec 2019 07:28:32 +0000
Message-ID: <74110.rc359718208@nixpkgs.nixlore.dev>
In-Reply-To: <74110.rc359597120@nixpkgs.nixlore.dev>
References: <74110@nixpkgs.nixlore.dev> <74110.rc359597120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74110#discussion_r359718208
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  checkInputs = [ bottle pytest pytestcov ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m pytest tests/test_parser.py
> +    ${python.interpreter} -m pytest tests/test_model.py
> +    ${python.interpreter} -m pytest tests/test_variant_m3u8.py

done
