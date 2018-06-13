From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Wed, 13 Jun 2018 15:12:00 +0000
Message-ID: <41894.rc195122892@nixpkgs.nixlore.dev>
In-Reply-To: <41894.rc195116666@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev> <41894.rc195116666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#discussion_r195122892
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -24,11 +24,11 @@
>  
>  buildPythonPackage rec {
>    pname = "notebook";
> -  version = "5.4.1";
> +  version = "5.5.0";

Adding `selenium` to `checkInputs` fixes it (selenium changelog: https://github.com/jupyter/notebook/blob/master/docs/source/changelog.rst).

Edit: I accidentally tested the downgraded package. It does fix the selenium import error, but it still doesn't build:
```
ERROR: notebook.tests.selenium.test_dashboard_nav.test_items
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/n6m5xs9riz93p8np0ab131hjdmgpi028-python3.6-nose-1.3.7/lib/python3.6/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
TypeError: test_items() missing 1 required positional argument: 'authenticated_browser'
-------------------- >> begin captured logging << --------------------
NotebookApp: INFO: Shutting down 0 kernels
--------------------- >> end captured logging << ---------------------
```
and various other errors complaining about that same positional argument.
