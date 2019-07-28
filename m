From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Sun, 28 Jul 2019 12:34:19 +0000
Message-ID: <65026.rc307999677@nixpkgs.nixlore.dev>
In-Reply-To: <65026.rc307990796@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev> <65026.rc307990796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#discussion_r307999677
X-GitHub-Login: FRidh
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

Yes, to get this in it needs to support the pendulum version we have in the package set.
