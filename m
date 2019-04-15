From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Mon, 15 Apr 2019 06:55:57 +0000
Message-ID: <57377.rc275225821@nixpkgs.nixlore.dev>
In-Reply-To: <57377.rc264424912@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev> <57377.rc264424912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#discussion_r275225821
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weasyprint/default.nix b/pkgs/development/python-modules/weasyprint/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  # ignore failing flake8-test
> +  prePatch = ''
> +    substituteInPlace setup.cfg \
> +        --replace '[tool:pytest]' '[tool:pytest]\nflake8-ignore = E501'
> +  '';
> +
> +  checkInputs = [ pytestrunner pytest-isort pytest-flake8 pytestcov ];

done
