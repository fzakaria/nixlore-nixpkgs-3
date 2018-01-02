From: "idontgetoutmuch" <idontgetoutmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add the python package 'us' and update 'jellyfish'
Date: Tue, 02 Jan 2018 16:45:14 +0000
Message-ID: <33334.c354811255@nixpkgs.nixlore.dev>
In-Reply-To: <33334@nixpkgs.nixlore.dev>
References: <33334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33334#issuecomment-354811255
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
bash-3.2$ nix-shell -p python35Packages.jellyfish --run "python3" -I nixpkgs=/Users/dom/nixpkgs
Python 3.5.4 (default, Dec 22 2017, 19:58:24) 
[GCC 4.2.1 Compatible Clang 4.0.1 (tags/RELEASE_401/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import pkg_resources
>>> pkg_resources.get_distribution("jellyfish").version
'0.5.6'
```

and

```
bash-3.2$ nix-env -f /Users/dom/nixpkgs -qaP -A python35Packages | grep -i jelly
python35Packages.jellyfish                             python3.5-jellyfish-0.5.6
```

but

```
bash-3.2$ nix-shell -p python35Packages.us --run "python3" -I nixpkgs=/Users/dom/nixpkgs
these derivations will be built:
  /nix/store/7h1a989qcms53njd417ysxq9s9wvsfxq-python3.5-us-1.0.0.drv
building path(s) ‘/nix/store/jfp0d1xw15xz9pb0f3k3hh21zz1xr7r0-python3.5-us-1.0.0’
unpacking sources
unpacking source archive /nix/store/zwxy4pf14pxdr78cdzaaas08b05m4j5i-us-1.0.0.tar.gz
source root is us-1.0.0
setting SOURCE_DATE_EPOCH to timestamp 1503347245 of file us-1.0.0/us.egg-info/SOURCES.txt
patching sources
configuring
building
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/us
copying us/unitedstatesofamerica.py -> build/lib/us
copying us/__init__.py -> build/lib/us
copying us/states.py -> build/lib/us
creating build/lib/us/cli
copying us/cli/__init__.py -> build/lib/us/cli
copying us/cli/states.py -> build/lib/us/cli
running egg_info
writing us.egg-info/PKG-INFO
writing entry points to us.egg-info/entry_points.txt
writing dependency_links to us.egg-info/dependency_links.txt
writing requirements to us.egg-info/requires.txt
writing top-level names to us.egg-info/top_level.txt
reading manifest file 'us.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'us.egg-info/SOURCES.txt'
copying us/states.pkl -> build/lib/us
installing to build/bdist.macosx-10.6-x86_64/wheel
running install
running install_lib
creating build/bdist.macosx-10.6-x86_64
creating build/bdist.macosx-10.6-x86_64/wheel
creating build/bdist.macosx-10.6-x86_64/wheel/us
copying build/lib/us/unitedstatesofamerica.py -> build/bdist.macosx-10.6-x86_64/wheel/us
copying build/lib/us/states.pkl -> build/bdist.macosx-10.6-x86_64/wheel/us
copying build/lib/us/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/us
creating build/bdist.macosx-10.6-x86_64/wheel/us/cli
copying build/lib/us/cli/__init__.py -> build/bdist.macosx-10.6-x86_64/wheel/us/cli
copying build/lib/us/cli/states.py -> build/bdist.macosx-10.6-x86_64/wheel/us/cli
copying build/lib/us/states.py -> build/bdist.macosx-10.6-x86_64/wheel/us
running install_egg_info
Copying us.egg-info to build/bdist.macosx-10.6-x86_64/wheel/us-1.0.0-py3.5.egg-info
running install_scripts
creating build/bdist.macosx-10.6-x86_64/wheel/us-1.0.0.dist-info/WHEEL
creating '/private/tmp/nix-build-python3.5-us-1.0.0.drv-1/us-1.0.0/dist/us-1.0.0-py3-none-any.whl' and adding '.' to it
adding 'us/__init__.py'
adding 'us/states.pkl'
adding 'us/states.py'
adding 'us/unitedstatesofamerica.py'
adding 'us/cli/__init__.py'
adding 'us/cli/states.py'
adding 'us-1.0.0.dist-info/DESCRIPTION.rst'
adding 'us-1.0.0.dist-info/entry_points.txt'
adding 'us-1.0.0.dist-info/metadata.json'
adding 'us-1.0.0.dist-info/top_level.txt'
adding 'us-1.0.0.dist-info/WHEEL'
adding 'us-1.0.0.dist-info/METADATA'
adding 'us-1.0.0.dist-info/RECORD'
installing
/private/tmp/nix-build-python3.5-us-1.0.0.drv-1/us-1.0.0/dist /private/tmp/nix-build-python3.5-us-1.0.0.drv-1/us-1.0.0
Processing ./us-1.0.0-py3-none-any.whl
Collecting jellyfish==0.5.6 (from us==1.0.0)
  Could not find a version that satisfies the requirement jellyfish==0.5.6 (from us==1.0.0) (from versions: )
No matching distribution found for jellyfish==0.5.6 (from us==1.0.0)
builder for ‘/nix/store/7h1a989qcms53njd417ysxq9s9wvsfxq-python3.5-us-1.0.0.drv’ failed with exit code 1
error: build of ‘/nix/store/7h1a989qcms53njd417ysxq9s9wvsfxq-python3.5-us-1.0.0.drv’ failed
/nix/var/nix/profiles/default/bin/nix-shell: failed to build all dependencies
```
