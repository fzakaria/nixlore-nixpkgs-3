From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Tue, 07 Apr 2020 19:13:58 +0000
Message-ID: <78772.rc405050531@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.2df8238f4ed9@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.2df8238f4ed9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r405050531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipyvue/default.nix b/pkgs/development/python-modules/ipyvue/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, fetchPypi
> +  # Python Inputs
> +, ipywidgets
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ipyvue";
> +  version = "1.3.1";

```suggestion
  version = "1.3.1";
  disabled = isPy27;
```
```
    File "/nix/store/3n9sxl9nbj5ijn6dnwxajvy3wzy27sdc-python2.7-ipyvue-1.3.1/lib/python2.7/site-packages/ipyvue/__init__.py", line 4, in <module>
      from .VueTemplateWidget import VueTemplate  # noqa: F401
    File "/nix/store/3n9sxl9nbj5ijn6dnwxajvy3wzy27sdc-python2.7-ipyvue-1.3.1/lib/python2.7/site-packages/ipyvue/VueTemplateWidget.py", line 37
      widget = getattr(module, class_name)(**props, model_id=content['id'])
                                                  ^
  SyntaxError: invalid syntax
cannot build derivation '/nix/store/bf7f485yxdh2fcqsiqz923h4cmzilq0a-python2.7-ipyvuetify-1.2.2.drv': 1 dependencies couldn't be built
```
