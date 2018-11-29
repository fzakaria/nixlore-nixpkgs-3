From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Upgrade and fix few broken python packages
Date: Thu, 29 Nov 2018 16:04:46 +0000
Message-ID: <51230.rc237549528@nixpkgs.nixlore.dev>
In-Reply-To: <51230.rc237548095@nixpkgs.nixlore.dev>
References: <51230@nixpkgs.nixlore.dev> <51230.rc237548095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51230#discussion_r237549528
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    pytest tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Microframework";

I was using my tool https://github.com/costrouc/nixpkgs-dev-tools/blob/master/python/python-package-init.py and it grabbed the https://github.com/aws/chalice/blob/master/setup.py#L25 was being lazy.

I'll change it to "Python Serverless Microframework for AWS"
