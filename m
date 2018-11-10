From: "jethrokuan" <jethrokuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Sat, 10 Nov 2018 16:43:19 +0000
Message-ID: <49676.c437597219@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437597219
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't build it locally with `propogatedBuildInputs`, it would attempt to install `six` and fail.

```
building '/nix/store/hd5zykp5kcn33qy8m6bc2s33cg0xp873-python3.6-gin-config-0.1.1.2.drv'...
unpacking sources
unpacking source archive /nix/store/y4d9jkfa89dd0b2z2bkkdfwlclb8l127-gin-config-0.1.1.2.tar.gz
source root is gin-config-0.1.1.2
setting SOURCE_DATE_EPOCH to timestamp 1531854765 of file gin-config-0.1.1.2/setup.cfg
patching sources
configuring
building
['six >= 1.10.0']
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/gin
copying gin/utils.py -> build/lib/gin
copying gin/__init__.py -> build/lib/gin
copying gin/selector_map.py -> build/lib/gin
copying gin/config.py -> build/lib/gin
copying gin/config_parser.py -> build/lib/gin
creating build/lib/gin/tf
copying gin/tf/external_configurables.py -> build/lib/gin/tf
copying gin/tf/utils.py -> build/lib/gin/tf
copying gin/tf/__init__.py -> build/lib/gin/tf
running egg_info
writing gin_config.egg-info/PKG-INFO
writing dependency_links to gin_config.egg-info/dependency_links.txt
writing requirements to gin_config.egg-info/requires.txt
writing top-level names to gin_config.egg-info/top_level.txt
reading manifest file 'gin_config.egg-info/SOURCES.txt'
writing manifest file 'gin_config.egg-info/SOURCES.txt'
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/gin
copying build/lib/gin/utils.py -> build/bdist.linux-x86_64/wheel/gin
creating build/bdist.linux-x86_64/wheel/gin/tf
copying build/lib/gin/tf/external_configurables.py -> build/bdist.linux-x86_64/wheel/gin/tf
copying build/lib/gin/tf/utils.py -> build/bdist.linux-x86_64/wheel/gin/tf
copying build/lib/gin/tf/__init__.py -> build/bdist.linux-x86_64/wheel/gin/tf
copying build/lib/gin/__init__.py -> build/bdist.linux-x86_64/wheel/gin
copying build/lib/gin/selector_map.py -> build/bdist.linux-x86_64/wheel/gin
copying build/lib/gin/config.py -> build/bdist.linux-x86_64/wheel/gin
copying build/lib/gin/config_parser.py -> build/bdist.linux-x86_64/wheel/gin
running install_egg_info
Copying gin_config.egg-info to build/bdist.linux-x86_64/wheel/gin_config-0.1.1.2-py3.6.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/gin_config-0.1.1.2.dist-info/WHEEL
creating 'dist/gin_config-0.1.1.2-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'gin/__init__.py'
adding 'gin/config.py'
adding 'gin/config_parser.py'
adding 'gin/selector_map.py'
adding 'gin/utils.py'
adding 'gin/tf/__init__.py'
adding 'gin/tf/external_configurables.py'
adding 'gin/tf/utils.py'
adding 'gin_config-0.1.1.2.dist-info/METADATA'
adding 'gin_config-0.1.1.2.dist-info/WHEEL'
adding 'gin_config-0.1.1.2.dist-info/top_level.txt'
adding 'gin_config-0.1.1.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/gin-config-0.1.1.2/dist /build/gin-config-0.1.1.2
Processing ./gin_config-0.1.1.2-py3-none-any.whl
Collecting six>=1.10.0 (from gin-config==0.1.1.2)
  Could not find a version that satisfies the requirement six>=1.10.0 (from gin-config==0.1.1.2) (from versions: )
No matching distribution found for six>=1.10.0 (from gin-config==0.1.1.2)
builder for '/nix/store/hd5zykp5kcn33qy8m6bc2s33cg0xp873-python3.6-gin-config-0.1.1.2.drv' failed with exit code 1
cannot build derivation '/nix/store/bx3jacj0jyzkg8dlsyh6sh4rsyxan985-python3-3.6.6-env.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bx3jacj0jyzkg8dlsyh6sh4rsyxan985-python3-3.6.6-env.drv' failed
```
