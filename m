From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdevplatform 5 fails to build on unstable
Date: Sat, 28 Jan 2017 17:49:07 +0000
Message-ID: <22233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22233
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Trying to update unstable from 17.03.git.f673243 to f66d7823ece6fa4bf99e56fa4b4cb0ab16522839 (current nixos-unstable), while trying to build kdevelop 5 it will try to build kdevplatform and will fail with the following message:


```
...
Scanning dependencies of target kdevprojectfilter
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfilterprovider.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfilter.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfilterdebug.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/filter.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfilterconfigpage.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/filtermodel.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/comboboxdelegate.cpp.o
[ 96%] Building CXX object plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfiltersettings.cpp.o
In file included from /tmp/nix-build-kdevplatform-5.0.3.drv-0/kdevplatform-5.0.3/build/plugins/projectfilter/projectfiltersettings.h:6:0,
                 from /tmp/nix-build-kdevplatform-5.0.3.drv-0/kdevplatform-5.0.3/build/plugins/projectfilter/projectfiltersettings.cpp:4:
/tmp/nix-build-kdevplatform-5.0.3.drv-0/kdevplatform-5.0.3/project/projectconfigskeleton.h: In constructor 'ProjectFilterSettings::ProjectFilterSettings(KSharedConfig::Ptr)':
/tmp/nix-build-kdevplatform-5.0.3.drv-0/kdevplatform-5.0.3/project/projectconfigskeleton.h:66:15: error: 'KDevelop::ProjectConfigSkeleton::ProjectConfigSkeleton(KSharedConfigPtr)' is private
      explicit ProjectConfigSkeleton( KSharedConfigPtr config );
               ^
/tmp/nix-build-kdevplatform-5.0.3.drv-0/kdevplatform-5.0.3/build/plugins/projectfilter/projectfiltersettings.cpp:47:45: error: within this context
   : KDevelop::ProjectConfigSkeleton( config )
                                             ^
make[2]: *** [plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/build.make:244: plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/projectfiltersettings.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:12894: plugins/projectfilter/CMakeFiles/kdevprojectfilter.dir/all] Error 2
make: *** [Makefile:139: all] Error 2
builder for ‘/nix/store/qrngkxqy48z9nabhczlhfk8p67v87n9w-kdevplatform-5.0.3.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/brn7xbj3mwdg953gzj4d3whwzdy7hf6y-kdevelop-5.0.3.drv’: 1 dependencies couldn't be built
...
```

### Steps to reproduce
As far as I can tell, try to install kdevelop on unstable.


## Technical details
NixOS 17.03.git.f673243 -> f66d7823ece6fa4bf99e56fa4b4cb0ab16522839

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22233
