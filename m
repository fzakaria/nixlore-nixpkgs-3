From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.koji: 1.13.0 -> 1.14.3, addressing CVE-2019-17109
Date: Tue, 29 Oct 2019 01:36:15 +0000
Message-ID: <72202.rc339861492@nixpkgs.nixlore.dev>
In-Reply-To: <72202.patch.605a7b31d787@nixpkgs.nixlore.dev>
References: <72202@nixpkgs.nixlore.dev> <72202.patch.605a7b31d787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72202#discussion_r339861492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/koji/default.nix b/pkgs/development/python-modules/koji/default.nix
> @@ -2,12 +2,12 @@
>  
>  buildPythonPackage rec {
>    pname = "koji";
> -  version = "1.13.0";
> +  version = "1.14.3";
>    format = "other";

still python2 only
```suggestion
  format = "other";
  disabled = !isPy27;
```

```
[nix-shell:~/.cache/nix-review/pr-72202]$ nix-shell --pure -p "with import ./nixpkgs {}; python3Packages.koji"

[nix-shell:~/.cache/nix-review/pr-72202]$ kojira --help
  File "/nix/store/5h0gb4z3614ndgskmyc2j888dd5dkw1d-python3.7-koji-1.14.3/bin/.kojira-wrapped", line 150
    except OSError, e:
                  ^
SyntaxError: invalid syntax
```
