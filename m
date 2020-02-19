From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ansible-runner: skip failing test on Catalina
Date: Wed, 19 Feb 2020 03:12:36 +0000
Message-ID: <80484.rc381056106@nixpkgs.nixlore.dev>
In-Reply-To: <80484.patch.c61bb59843c3@nixpkgs.nixlore.dev>
References: <80484@nixpkgs.nixlore.dev> <80484.patch.c61bb59843c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80484#discussion_r381056106
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
> @@ -30,8 +31,10 @@ buildPythonPackage rec {
>      six
>    ];
>  
> +  # test_process_isolation_settings is currently broken on Darwin Catalina
> +  # https://github.com/ansible/ansible-runner/issues/413
>    checkPhase = ''
> -    HOME=$(mktemp -d) pytest --ignore test/unit/test_runner.py -k "not test_prepare"
> +    HOME=$(mktemp -d) pytest --ignore test/unit/test_runner.py -k "not test_prepare${lib.optionalString stdenv.isDarwin " and not test_process_isolation_settings"}"

all tests have to be prefixed with test_, so it's not very useful to identify tests. And I think i would prefer the whitespace to be around the entry
```suggestion
    HOME=$TMPDIR pytest \
      --ignore test/unit/test_runner.py \
      -k "not prepare ${lib.optionalString stdenv.isDarwin "and not process_isolation_settings"}"
```
