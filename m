From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Mon, 26 Aug 2019 16:18:06 +0000
Message-ID: <65026.rc317680494@nixpkgs.nixlore.dev>
In-Reply-To: <65026.rc307990796@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev> <65026.rc307990796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#discussion_r317680494
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -0,0 +1,181 @@
> [...]
> +, enum34
> +, typing
> +, nose
> +, isPy27
> +}:
> +
> +let # import error "from pendulum import Pendulum" due to 2.x
> +    pendulum1 = pendulum.overrideAttrs (super: rec {

Treating airflow itself as an application rather than a library sounds like a good way to go, with all of the dependencies aside from pendulum being regular python packages in the distribution.  

I'd really like to be able to use this from NixPkg and appreciate the work the two of you are doing, btw!
