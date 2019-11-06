From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 06 Nov 2019 23:39:30 +0000
Message-ID: <61253.rc343385478@nixpkgs.nixlore.dev>
In-Reply-To: <61253.rc343326016@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.rc343326016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r343385478
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +      --replace "scikit-image~=0.14.0" "scikit-image" \
> +      --replace "scikit-learn~=0.19.2" "scikit-learn" \
> +      --replace "ruamel.yaml==0.15" "ruamel.yaml"
> +  '';
> +  /* checkInputs = with python3Packages; [ */
> +      /* py */
> +  /* ]; */
> +  doCheck = false;

Looks like tests uses tk backend for matplotlib, which requires GUI:
```
ImportError: Failed to import test module: deeplabcut
Traceback (most recent call last):
  File "/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/lib/python3.7/unittest/loader.py", line 470, in _find_test_path
    package = self._get_module_from_name(name)
  File "/nix/store/zdh16dcvjw99ybam59zd2ijb6bx138j0-python3-3.7.5/lib/python3.7/unittest/loader.py", line 377, in _get_module_from_name
    __import__(name)
  File "/build/deeplabcut-2.1.3/deeplabcut/__init__.py", line 29, in <module>
    from deeplabcut import generate_training_dataset
  File "/build/deeplabcut-2.1.3/deeplabcut/generate_training_dataset/__init__.py", line 19, in <module>
    from deeplabcut.generate_training_dataset.labeling_toolbox import *
  File "/build/deeplabcut-2.1.3/deeplabcut/generate_training_dataset/labeling_toolbox.py", line 27, in <module>
    from deeplabcut.utils import auxiliaryfunctions
  File "/build/deeplabcut-2.1.3/deeplabcut/utils/__init__.py", line 1, in <module>
    from deeplabcut.utils.make_labeled_video import *
  File "/build/deeplabcut-2.1.3/deeplabcut/utils/make_labeled_video.py", line 34, in <module>
    mpl.use('TkAgg')
  File "/nix/store/6nd5i3czj5nm74fz74x2rzzpi9sjn2is-python3.7-matplotlib-3.1.1/lib/python3.7/site-packages/matplotlib/cbook/deprecation.py", line 307, in wrapper
    return func(*args, **kwargs)
  File "/nix/store/6nd5i3czj5nm74fz74x2rzzpi9sjn2is-python3.7-matplotlib-3.1.1/lib/python3.7/site-packages/matplotlib/__init__.py", line 1309, in use
    switch_backend(name)
  File "/nix/store/6nd5i3czj5nm74fz74x2rzzpi9sjn2is-python3.7-matplotlib-3.1.1/lib/python3.7/site-packages/matplotlib/pyplot.py", line 236, in switch_backend
    newbackend, required_framework, current_framework))
ImportError: Cannot load backend 'TkAgg' which requires the 'tk' interactive framework, as 'headless' is currently running
```
