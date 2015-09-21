From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdevplatform fails to build
Date: Mon, 21 Sep 2015 19:25:22 +0000
Message-ID: <9981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9981
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest master kdevplatform fails:

```
In file included from /tmp/nix-build-kdevplatform-1.7.1.drv-0/kdevplatform-1.7.1/plugins/subversion/kdevsvncpp/client_ls.cpp:31:0:
/nix/store/2aya02921d4h83rjx29w7jbc3p7xrpcn-subversion-1.9.1/include/subversion-1/svn_sorts.h:55:16: error: forward declaration of 'svn_sort__item_t {aka struct svn_sort__item_t}'
 typedef struct svn_sort__item_t svn_sort__item_t;
                ^
plugins/subversion/CMakeFiles/kdevsubversion.dir/build.make:770: recipe for target 'plugins/subversion/CMakeFiles/kdevsubversion.dir/kdevsvncpp/client_ls.cpp.o' failed
make[2]: *** [plugins/subversion/CMakeFiles/kdevsubversion.dir/kdevsvncpp/client_ls.cpp.o] Error 1
CMakeFiles/Makefile2:11240: recipe for target 'plugins/subversion/CMakeFiles/kdevsubversion.dir/all' failed
make[1]: *** [plugins/subversion/CMakeFiles/kdevsubversion.dir/all] Error 2
Makefile:138: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/015gg45hvpwdqn6sv7qnqgbq3mln2j4s-kdevplatform-1.7.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/hriwhf38mnljj2gb25n5i616gs3hlvxd-kdevelop-4.7.1.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9981
