From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: init at 0.11.2
Date: Thu, 12 Apr 2018 10:32:55 +0000
Message-ID: <38786.rc181035837@nixpkgs.nixlore.dev>
In-Reply-To: <38786.patch.d2e58dbbb1a2@nixpkgs.nixlore.dev>
References: <38786@nixpkgs.nixlore.dev> <38786.patch.d2e58dbbb1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38786#discussion_r181035837
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} -m unittest discover -s tests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "i18n and l10n support for Flask based on Babel and pytz";

Just use

> Adds i18n/l10n support to Flask applications

from PyPI and you get the capitalization required by https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes.
