From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.12.3 -> 1.17.0
Date: Fri, 06 Sep 2019 06:20:05 +0000
Message-ID: <68183.rc321589735@nixpkgs.nixlore.dev>
In-Reply-To: <68183.patch.7b4132f99e29@nixpkgs.nixlore.dev>
References: <68183@nixpkgs.nixlore.dev> <68183.patch.7b4132f99e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68183#discussion_r321589735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -2,12 +2,12 @@
>  , pytest, pytestrunner, pytestcov, mock, glibcLocales, lxml, boto3, requests, click, configparser }:
>  
>  buildPythonPackage rec {
> -  version = "1.12.3";
>    pname = "aws-adfs";
> +  version = "1.17.0";

Although it builds, I get the following error with python2:
```
[nix-shell:/home/jon/.cache/nix-review/pr-68183]$ ./results/python27Packages.aws-adfs/bin/aws-adfs
Traceback (most recent call last):
  File "/nix/store/0fd75gk77ccl4rv5aniymnw142f9ij2n-python2.7-aws-adfs-1.17.0/bin/.aws-adfs-wrapped", line 7, in <module>
    from aws_adfs.commands import cli
  File "/nix/store/plcsb62sjrljf6ip0ifj8n027wns01ac-python3.7-aws-adfs-1.17.0/lib/python3.7/site-packages/aws_adfs/commands.py", line 9, in <module>
    from . import login
  File "/nix/store/plcsb62sjrljf6ip0ifj8n027wns01ac-python3.7-aws-adfs-1.17.0/lib/python3.7/site-packages/aws_adfs/login.py", line 11, in <module>
    from . import authenticator
  File "/nix/store/plcsb62sjrljf6ip0ifj8n027wns01ac-python3.7-aws-adfs-1.17.0/lib/python3.7/site-packages/aws_adfs/authenticator.py", line 2, in <module>
    import lxml.etree as ET
ImportError: No module named etree
```
```suggestion
  disabled = isPy27;
  
```
