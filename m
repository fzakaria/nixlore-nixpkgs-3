From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Sat, 09 Nov 2019 04:33:15 +0000
Message-ID: <73074.rc344428627@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc344412255@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc344412255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r344428627
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wtf-peewee/default.nix b/pkgs/development/python-modules/wtf-peewee/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    peewee
> +    wtforms
> +  ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} runtests.py

${python.interpreter} is correct, it allows for other interpreters such as pypy
