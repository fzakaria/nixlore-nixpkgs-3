From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pygal: fix build by forcing pytest_3 - staging rebase
Date: Wed, 22 May 2019 05:14:27 +0000
Message-ID: <60888.rc286315766@nixpkgs.nixlore.dev>
In-Reply-To: <60888.patch.4cf439c4162d@nixpkgs.nixlore.dev>
References: <60888@nixpkgs.nixlore.dev> <60888.patch.4cf439c4162d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60888#discussion_r286315766
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygal/default.nix b/pkgs/development/python-modules/pygal/default.nix
> @@ -26,14 +26,11 @@ buildPythonPackage rec {
> [...]
> -    # https://github.com/Kozea/pygal/issues/430
> -    pytestrunner
> +    (pytestrunner.override {pytest = pytest_3;})
>    ];
>  
>    checkInputs = [
> -    pytest
> +    pytest_3

I think it's not needed to bump to pytest_3, because we could fix setup.cfg:
```diff
diff --git i/pkgs/development/python-modules/pygal/default.nix w/pkgs/development/python-modules/pygal/default.nix
index b0d533f5d68..e8b82d53d93 100644
--- i/pkgs/development/python-modules/pygal/default.nix
+++ w/pkgs/development/python-modules/pygal/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage rec {
   preCheck = ''
     # necessary on darwin to pass the testsuite
     export LANG=en_US.UTF-8
+    # Fix setup.cfg for recent pytest versions. Remove with the next release
+    substituteInPlace setup.cfg --replace "[pytest]" "[tool:pytest]"
   '';
 
   propagatedBuildInputs = [ cairosvg tinycss cssselect ]
```
it was already [fixed in upstream](https://github.com/Kozea/pygal/commit/baeb3eb5540c1664d3c189b20cdf9e9595bbe012), but the patch doesn't apply cleanly. Besides that LGTM
