From: "jacg" <jacg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webmacs: init at version 0.8
Date: Thu, 19 Sep 2019 16:12:20 +0000
Message-ID: <69088.rc326261834@nixpkgs.nixlore.dev>
In-Reply-To: <69088.rc326253796@nixpkgs.nixlore.dev>
References: <69088@nixpkgs.nixlore.dev> <69088.rc326253796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69088#discussion_r326261834
X-GitHub-Login: jacg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  buildInputs = [
> +    python3Packages.pygments
> +    qtbase
> +  ];
> +
> +  doCheck = false;
> +

This whole set of changes (AFAICT) is one of the things I have tried already. I have about 3 different attempts which all end up with
````
Traceback (most recent call last):
  File "/nix/store/m9vrb25cp52dq5ccpzx33rgnpn5lj6bk-webmacs-0.8/bin/.webmacs-wrapped", line 11, in <module>
    sys.exit(main())
  File "/nix/store/m9vrb25cp52dq5ccpzx33rgnpn5lj6bk-webmacs-0.8/lib/python3.7/site-packages/webmacs/main.py", line 284, in main
    ], instance_name=opts.instance, profile_name=opts.profile)
  File "/nix/store/m9vrb25cp52dq5ccpzx33rgnpn5lj6bk-webmacs-0.8/lib/python3.7/site-packages/webmacs/application.py", line 151, in __init__
    self.profile.enable(self)
  File "/nix/store/m9vrb25cp52dq5ccpzx33rgnpn5lj6bk-webmacs-0.8/lib/python3.7/site-packages/webmacs/profile.py", line 59, in enable
    h = handler(app)
  File "/nix/store/m9vrb25cp52dq5ccpzx33rgnpn5lj6bk-webmacs-0.8/lib/python3.7/site-packages/webmacs/scheme_handlers/webmacs/__init__.py", line 59, in __init__
    loader=PackageLoader(__name__),
  File "/nix/store/lvx5mn52bw0ly7nc9ad398k1m9hq29ji-python3.7-Jinja2-2.10.1/lib/python3.7/site-packages/jinja2/loaders.py", line 222, in __init__
    from pkg_resources import DefaultProvider, ResourceManager, \
ModuleNotFoundError: No module named 'pkg_resources'
````
