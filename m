From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.stack-data: init at 0.0.7
Date: Thu, 19 Nov 2020 17:46:32 +0000
Message-ID: <88494.rc527080185@nixpkgs.nixlore.dev>
In-Reply-To: <88494.patch.312f23de2902@nixpkgs.nixlore.dev>
References: <88494@nixpkgs.nixlore.dev> <88494.patch.312f23de2902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88494#discussion_r527080185
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stack-data/default.nix b/pkgs/development/python-modules/stack-data/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    executing
> +    pure-eval
> +  ];
> +
> +  checkInputs = [
> +    littleutils
> +    pygments
> +    pytest

```suggestion
    pytestCheckHook
```
tests aren't actually being ran
```
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
pytestcachePhase
/nix/store/v12flc8l02vg93dynbyrp46q99bks7fd-python3.8-stack_data-0.0.7
```
