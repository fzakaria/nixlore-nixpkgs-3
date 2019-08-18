From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Sun, 18 Aug 2019 02:10:48 +0000
Message-ID: <65775.rc314965691@nixpkgs.nixlore.dev>
In-Reply-To: <65775.patch.a141544cb587@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.patch.a141544cb587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r314965691
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruffus/default.nix b/pkgs/development/python-modules/ruffus/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  checkInputs = [
> +    gevent
> +    hostname
> +    pytest
> +  ];
> +
> +  checkPhase = ''

Does this work?
```
checkPhase = null;

preCheck = ''
  export HOME=$TMPDIR
'';

makefile = "ruffus/test/MakeFile"

checkTarget = "all"

checkFlags = [
  "PYTEST_OPTIONS='-q --disable-warnings'"
];
```

we don't `cd` because of setting `makefile`
