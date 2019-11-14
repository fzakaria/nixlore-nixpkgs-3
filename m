From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Thu, 14 Nov 2019 15:26:06 +0000
Message-ID: <73074.rc346377805@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc345999516@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc345999516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346377805
X-GitHub-Login: ingenieroariel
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

Did this:

```
   patches = [
+       # Not yet accepted: https://github.com/apache/airflow/pull/6562
      (fetchpatch {
+       name = "avoid-warning-from-abc.collections";
        url = https://patch-diff.githubusercontent.com/raw/apache/airflow/pull/6562.patch;
        sha256 = "0swpay1qlb7f9kgc56631s1qd9k82w4nw2ggvkm7jvxwf056k61z";
      })
+       # Not yet accepted: https://github.com/apache/airflow/pull/6561
      (fetchpatch {
+       name = "pendulum2-compatibility"; 
        url = https://patch-diff.githubusercontent.com/raw/apache/airflow/pull/6561.patch;
        sha256 = "17hw8qyd4zxvib9zwpbn32p99vmrdz294r31gnsbkkcl2y6h9knk";

```
