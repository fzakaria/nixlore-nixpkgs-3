From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.19.1 -> 1.20.0; fix build
Date: Fri, 13 Dec 2019 00:10:33 +0000
Message-ID: <75536.rc357432674@nixpkgs.nixlore.dev>
In-Reply-To: <75536.patch.826f00733159@nixpkgs.nixlore.dev>
References: <75536@nixpkgs.nixlore.dev> <75536.patch.826f00733159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75536#discussion_r357432674
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-adfs/default.nix b/pkgs/development/python-modules/aws-adfs/default.nix
> @@ -1,13 +1,14 @@
> [...]
> -, pytest, pytestrunner, pytestcov, mock, glibcLocales, lxml, boto3, requests, click, configparser }:
> +, pytest, pytestrunner, pytestcov, mock, glibcLocales, lxml, boto3
> +, requests, click, configparser, fido2 }:
>  
>  buildPythonPackage rec {
>    pname = "aws-adfs";
> -  version = "1.19.1";
> +  version = "1.20.0";

to "fix" python2 issue
```suggestion
  version = "1.20.0";
  disabled = isPy27;
```
