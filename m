From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:02:03 +0000
Message-ID: <73074.rc345999516@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r345999516
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-airflow/default.nix b/pkgs/development/python-modules/apache-airflow/default.nix
> @@ -0,0 +1,184 @@
> [...]
> +  };
> +
> +  patches = [
> +     (fetchpatch {
> +       url = https://patch-diff.githubusercontent.com/raw/apache/airflow/pull/6562.patch;
> +       sha256 = "0swpay1qlb7f9kgc56631s1qd9k82w4nw2ggvkm7jvxwf056k61z";
> +     })
> +     (fetchpatch {

do you mind adding a comment on what the patches due? and if relevant, if they should be removed on the next bump.
