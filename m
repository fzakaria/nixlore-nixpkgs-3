From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-adfs: 1.12.3 -> 1.17.0
Date: Sun, 08 Sep 2019 17:56:10 +0000
Message-ID: <68183.rc322021437@nixpkgs.nixlore.dev>
In-Reply-To: <68183.rc321589735@nixpkgs.nixlore.dev>
References: <68183@nixpkgs.nixlore.dev> <68183.rc321589735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68183#discussion_r322021437
X-GitHub-Login: bhipple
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

This does work on both python2 and python3, but since it's a cmdline devtool I think it should be in all-packages, rather than in python-modules.  I've updated the PR to move it accordingly.
