From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.svn_all_fast_export: init at 1.0.11
Date: Wed, 07 Feb 2018 22:01:28 +0000
Message-ID: <34684.c363925646@nixpkgs.nixlore.dev>
In-Reply-To: <34684@nixpkgs.nixlore.dev>
References: <34684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34684#issuecomment-363925646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34684&attempt_id=1a829a57-c664-4be3-9b22-408e940c5ad3)

Partial log (click to expand)
```
clang++ -c -pipe -stdlib=libc++ -O2 -std=gnu++11 -Wall -W -fPIC -DVER="\"1.0.11\"" -DQT_NO_DEBUG -DQT_CORE_LIB -I. -I. -isystem /nix/store/pfgy082fm0813gywb3m1fyhlz7rrc1vc-subversion-1.9.7-dev/include/subversion-1 -isystem /nix/store/p5gmrdn50fy3gm2637pap345h3yzyqah-apr-1.6.3-dev/include/apr-1 -I/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/va18i9srizmw1vgwafidnlqjjgf0wd3m-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib -o repository.o repository.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -std=gnu++11 -Wall -W -fPIC -DVER="\"1.0.11\"" -DQT_NO_DEBUG -DQT_CORE_LIB -I. -I. -isystem /nix/store/pfgy082fm0813gywb3m1fyhlz7rrc1vc-subversion-1.9.7-dev/include/subversion-1 -isystem /nix/store/p5gmrdn50fy3gm2637pap345h3yzyqah-apr-1.6.3-dev/include/apr-1 -I/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/va18i9srizmw1vgwafidnlqjjgf0wd3m-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib -o svn.o svn.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -std=gnu++11 -Wall -W -fPIC -DVER="\"1.0.11\"" -DQT_NO_DEBUG -DQT_CORE_LIB -I. -I. -isystem /nix/store/pfgy082fm0813gywb3m1fyhlz7rrc1vc-subversion-1.9.7-dev/include/subversion-1 -isystem /nix/store/p5gmrdn50fy3gm2637pap345h3yzyqah-apr-1.6.3-dev/include/apr-1 -I/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/va18i9srizmw1vgwafidnlqjjgf0wd3m-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib -o main.o main.cpp
clang++ -c -pipe -stdlib=libc++ -O2 -std=gnu++11 -Wall -W -fPIC -DVER="\"1.0.11\"" -DQT_NO_DEBUG -DQT_CORE_LIB -I. -I. -isystem /nix/store/pfgy082fm0813gywb3m1fyhlz7rrc1vc-subversion-1.9.7-dev/include/subversion-1 -isystem /nix/store/p5gmrdn50fy3gm2637pap345h3yzyqah-apr-1.6.3-dev/include/apr-1 -I/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib/QtCore.framework/Headers -I. -I/nix/store/va18i9srizmw1vgwafidnlqjjgf0wd3m-qtbase-5.10.0-dev/mkspecs/macx-clang -F/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib -o CommandLineParser.o CommandLineParser.cpp
clang++ -stdlib=libc++ -o ../svn-all-fast-export.app/Contents/MacOS/svn-all-fast-export ruleparser.o repository.o svn.o main.o CommandLineParser.o   -F/nix/store/k0agiis1m1sw4wz6vk77zyx2z8y7sjdd-qtbase-5.10.0/lib -lsvn_fs-1 -lsvn_repos-1 -lapr-1 -lsvn_subr-1 -framework QtCore -framework DiskArbitration -framework IOKit
make[1]: Leaving directory '/private/tmp/nix-build-svn-all-fast-export-1.0.11.drv-0/source/src'
installing
cp: cannot stat 'svn-all-fast-export': No such file or directory
builder for '/nix/store/yjmmybn467ds4k5ak4853dmsh1xcnpsc-svn-all-fast-export-1.0.11.drv' failed with exit code 1
error: build of '/nix/store/yjmmybn467ds4k5ak4853dmsh1xcnpsc-svn-all-fast-export-1.0.11.drv' failed
```
