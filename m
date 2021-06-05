From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.missingno: init at 0.4.2
Date: Sat, 05 Jun 2021 05:51:56 +0000
Message-ID: <71717.rc645947187@nixpkgs.nixlore.dev>
In-Reply-To: <71717.patch.91ebe8a874ce@nixpkgs.nixlore.dev>
References: <71717@nixpkgs.nixlore.dev> <71717.patch.91ebe8a874ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71717#discussion_r645947187
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/missingno/default.nix b/pkgs/development/python-modules/missingno/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    scipy
> +    seaborn
> +  ];
> +
> +  checkInputs = [ pytest ];
> +
> +  checkPhase = ''
> +  pytest tests/util_tests.py -k 'not cutoff'

Indentation + missing hooks, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/explicit-phases.md .

```suggestion
    runHook preCheck

    pytest tests/util_tests.py -k 'not cutoff'

    runHook postCheck
```
