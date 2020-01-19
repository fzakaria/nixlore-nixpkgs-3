From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: add `plexauth`, `plexapi`, `plexwebsocket`
Date: Sun, 19 Jan 2020 09:06:44 +0000
Message-ID: <78011.c575982635@nixpkgs.nixlore.dev>
In-Reply-To: <78011@nixpkgs.nixlore.dev>
References: <78011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78011#issuecomment-575982635
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer:

Two of these don't have any tests in their source. What is the convention for doCheck in that case? I left it in and set it to `true` in case they add tests in the future?

For `plexapi`, it complained about a missing dep, I added it, and then it gave zero test output...

Is this expected? Does that mean pytest runs them silently if they pass? Thanks for the info....
```
 nix-build -A python3Packages.plexapi
these derivations will be built:
  /nix/store/4yzfxmpk9k18gk5vmkibc0s9lagvv45d-python3.7-PlexAPI-3.2.0.drv
building '/nix/store/4yzfxmpk9k18gk5vmkibc0s9lagvv45d-python3.7-PlexAPI-3.2.0.drv'...
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/ljs4h4vqir1yvr2mxj62ak9sgblz4icf-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tools/plex-teardowntest.py
patching sources
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/plexapi
copying plexapi/video.py -> build/lib/plexapi
copying plexapi/utils.py -> build/lib/plexapi
copying plexapi/sync.py -> build/lib/plexapi
copying plexapi/settings.py -> build/lib/plexapi
copying plexapi/server.py -> build/lib/plexapi
copying plexapi/playqueue.py -> build/lib/plexapi
copying plexapi/playlist.py -> build/lib/plexapi
copying plexapi/photo.py -> build/lib/plexapi
copying plexapi/myplex.py -> build/lib/plexapi
copying plexapi/media.py -> build/lib/plexapi
copying plexapi/library.py -> build/lib/plexapi
copying plexapi/exceptions.py -> build/lib/plexapi
copying plexapi/config.py -> build/lib/plexapi
copying plexapi/compat.py -> build/lib/plexapi
copying plexapi/client.py -> build/lib/plexapi
copying plexapi/base.py -> build/lib/plexapi
copying plexapi/audio.py -> build/lib/plexapi
copying plexapi/alert.py -> build/lib/plexapi
copying plexapi/__init__.py -> build/lib/plexapi
installing to build/bdist.linux-x86_64/wheel
running install
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/__init__.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/alert.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/audio.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/base.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/client.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/compat.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/config.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/exceptions.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/library.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/media.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/myplex.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/photo.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/playlist.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/playqueue.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/server.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/settings.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/sync.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/utils.py -> build/bdist.linux-x86_64/wheel/plexapi
copying build/lib/plexapi/video.py -> build/bdist.linux-x86_64/wheel/plexapi
running install_egg_info
running egg_info
creating PlexAPI.egg-info
writing PlexAPI.egg-info/PKG-INFO
writing dependency_links to PlexAPI.egg-info/dependency_links.txt
writing requirements to PlexAPI.egg-info/requires.txt
writing top-level names to PlexAPI.egg-info/top_level.txt
writing manifest file 'PlexAPI.egg-info/SOURCES.txt'
reading manifest file 'PlexAPI.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'PlexAPI.egg-info/SOURCES.txt'
Copying PlexAPI.egg-info to build/bdist.linux-x86_64/wheel/PlexAPI-3.2.0-py3.7.egg-info
running install_scripts
adding license file "LICENSE.txt" (matched pattern "LICEN[CS]E*")
adding license file "AUTHORS.txt" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/PlexAPI-3.2.0.dist-info/WHEEL
creating 'dist/PlexAPI-3.2.0-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'plexapi/__init__.py'
adding 'plexapi/alert.py'
adding 'plexapi/audio.py'
adding 'plexapi/base.py'
adding 'plexapi/client.py'
adding 'plexapi/compat.py'
adding 'plexapi/config.py'
adding 'plexapi/exceptions.py'
adding 'plexapi/library.py'
adding 'plexapi/media.py'
adding 'plexapi/myplex.py'
adding 'plexapi/photo.py'
adding 'plexapi/playlist.py'
adding 'plexapi/playqueue.py'
adding 'plexapi/server.py'
adding 'plexapi/settings.py'
adding 'plexapi/sync.py'
adding 'plexapi/utils.py'
adding 'plexapi/video.py'
adding 'PlexAPI-3.2.0.dist-info/AUTHORS.txt'
adding 'PlexAPI-3.2.0.dist-info/LICENSE.txt'
adding 'PlexAPI-3.2.0.dist-info/METADATA'
adding 'PlexAPI-3.2.0.dist-info/WHEEL'
adding 'PlexAPI-3.2.0.dist-info/top_level.txt'
adding 'PlexAPI-3.2.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./PlexAPI-3.2.0-py3-none-any.whl
Requirement already satisfied: requests in /nix/store/sz8jskb1qkblwbwdp91mngh9c7m3kvix-python3.7-requests-2.22.0/lib/python3.7/site-packages (from PlexAPI==3.2.0) (2.22.0)
Requirement already satisfied: tqdm in /nix/store/w1ldm4gb8bahd0dswcy50rbjxf4ba8yv-python3.7-tqdm-4.40.2/lib/python3.7/site-packages (from PlexAPI==3.2.0) (4.40.2)
Requirement already satisfied: websocket-client in /nix/store/5586zvybx51riz524mz6ci2v88zkd6lk-python3.7-websocket_client-0.56.0/lib/python3.7/site-packages (from PlexAPI==3.2.0) (0.56.0)
Requirement already satisfied: chardet<3.1.0,>=3.0.2 in /nix/store/hsq42yg3hlsq56x9fdgim1p5mpyianjl-python3.7-chardet-3.0.4/lib/python3.7/site-packages (from requests->PlexAPI==3.2.0) (3.0.4)
Requirement already satisfied: urllib3!=1.25.0,!=1.25.1,<1.26,>=1.21.1 in /nix/store/66d0iy9idnmxvn76ycvmkr7m45n0lbwx-python3.7-urllib3-1.25.7/lib/python3.7/site-packages (from requests->PlexAPI==3.2.0) (1.25.7)
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/gwyk3ch8589mapwwf5h9lbgb0zjsksw1-python3.7-certifi-2019.11.28/lib/python3.7/site-packages (from requests->PlexAPI==3.2.0) (2019.11.28)
Requirement already satisfied: idna<2.9,>=2.5 in /nix/store/59685kz9w62b14q1zfhv6cana4rbqwgv-python3.7-idna-2.8/lib/python3.7/site-packages (from requests->PlexAPI==3.2.0) (2.8)
Requirement already satisfied: six in /nix/store/wpd893dshlnnf44i2ymmw4cwwq2jm6cg-python3.7-six-1.13.0/lib/python3.7/site-packages (from websocket-client->PlexAPI==3.2.0) (1.13.0)
Installing collected packages: PlexAPI
Successfully installed PlexAPI-3.2.0
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n7xann6cihk8y7ig9cb8544zif8dp12l-python3.7-PlexAPI-3.2.0
strip is /nix/store/x5m45fcnky99r0k41kmdwmjb7zw5k4z4-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7xann6cihk8y7ig9cb8544zif8dp12l-python3.7-PlexAPI-3.2.0/lib
patching script interpreter paths in /nix/store/n7xann6cihk8y7ig9cb8544zif8dp12l-python3.7-PlexAPI-3.2.0
checking for references to /build/ in /nix/store/n7xann6cihk8y7ig9cb8544zif8dp12l-python3.7-PlexAPI-3.2.0...
running install tests
no Makefile or custom buildPhase, doing nothing
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing PlexAPI.egg-info/PKG-INFO
writing dependency_links to PlexAPI.egg-info/dependency_links.txt
writing requirements to PlexAPI.egg-info/requires.txt
writing top-level names to PlexAPI.egg-info/top_level.txt
reading manifest file 'PlexAPI.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'PlexAPI.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
Finished executing setuptoolsCheckPhase
pytestcachePhase
/nix/store/n7xann6cihk8y7ig9cb8544zif8dp12l-python3.7-PlexAPI-3.2.0
```
