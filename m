From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mailnag package
Date: Thu, 11 Jun 2015 20:24:21 +0000
Message-ID: <8279.c111267061@nixpkgs.nixlore.dev>
In-Reply-To: <8279@nixpkgs.nixlore.dev>
References: <8279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8279#issuecomment-111267061
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mailnag copies the `Mailnag/common` directory to `Mailnag/build/patched/common`, patches the `dist_cfg.py` inside it and then specify the `Mailnag.commons` package directory using:

```
# setup.py:
setup(name=PACKAGE_NAME,
    # [...]
    package_dir = {'Mailnag.common' : os.path.join(BUILD_PATCH_DIR, 'common')},
    packages=['Mailnag', 'Mailnag.common', 'Mailnag.configuration', 'Mailnag.daemon', 'Mailnag.plugins'],
    # [...]
    cmdclass={'build': BuildData, 
            'install_data': InstallData,
            'uninstall': Uninstall}
```

The whole patching part:

```
from distutils.command.build import build
# [...]
BUILD_DIR = 'build'
for arg in sys.argv:
    if arg.startswith('--build-base='):
        BUILD_DIR = arg[13:]

BUILD_LOCALE_DIR = os.path.join(BUILD_DIR, 'locale')
BUILD_PATCH_DIR = os.path.join(BUILD_DIR, 'patched')
# [...]

class BuildData(build):
    def run (self):
        # [...]

        # remove patch dir (if existing)
        shutil.rmtree(BUILD_PATCH_DIR, ignore_errors = True)
        # copy mailnag source to build dir for patching purposes
        shutil.copytree('Mailnag/common', os.path.join(BUILD_PATCH_DIR, 'common'))

        # patch paths
        self._patch_file('./data/mailnag-config.desktop', os.path.join(BUILD_PATCH_DIR, 'mailnag-config.desktop'), '/usr', PREFIX)
        self._patch_file(os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), 
            './locale', os.path.join(PREFIX, 'share/locale'))
        self._patch_file(os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), 
            './Mailnag', os.path.join(PREFIX, INSTALL_LIB_DIR))
        self._patch_file(os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), os.path.join(BUILD_PATCH_DIR, 'common/dist_cfg.py'), 
            "'.'", "'%s'" % os.path.join(PREFIX, 'bin'))
        build.run (self)


    def _patch_file(self, infile, outfile, orig, replaced):
        with open(infile, 'r') as f:
            strn = f.read()
            strn = strn.replace(orig, replaced)
        with open(outfile, 'w') as f:
            f.write(strn)
```

There is also a difference in the output of nix-build. [The broken one:](https://gist.github.com/geerds/f0b1afdec73dfd89cafb#file-broken)

```
[...]
running build_py
package init file 'Mailnag/plugins/__init__.py' not found (or not a regular file)
running build_scripts
running install_lib
[...]
```

[working version:](https://gist.github.com/geerds/f0b1afdec73dfd89cafb#file-working)

```
[...]
running build_py
copying build/patched/common/dist_cfg.py -> build/lib/Mailnag/common
package init file 'Mailnag/plugins/__init__.py' not found (or not a regular file)
running build_scripts
running install_lib
[...]
```

We could either just patch the file manually or try to understand what's going wrong.
