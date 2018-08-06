From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-screensaver build failed
Date: Mon, 06 Aug 2018 14:54:32 +0000
Message-ID: <44523.c410736235@nixpkgs.nixlore.dev>
In-Reply-To: <44523@nixpkgs.nixlore.dev>
References: <44523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44523#issuecomment-410736235
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add to this the error from my local compilation:
```
gs-theme-manager.o: In function `gs_theme_info_new_from_matemenu_tree_entry':
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:244: undefined reference to `matemenu_tree_entry_get_name'
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:245: undefined reference to `matemenu_tree_entry_get_exec'
gs-theme-manager.o: In function `get_themes_tree':
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:405: undefined reference to `matemenu_tree_lookup'
gs-theme-manager.o: In function `gs_theme_manager_finalize':
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:432: undefined reference to `matemenu_tree_unref'
gs-theme-manager.o: In function `find_info_for_id':
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:277: undefined reference to `matemenu_tree_directory_get_contents'
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:284: undefined reference to `matemenu_tree_item_get_type'
gs-theme-manager.o: In function `make_theme_list':
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:342: undefined reference to `matemenu_tree_directory_get_contents'
/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src/gs-theme-manager.c:346: undefined reference to `matemenu_tree_item_get_type'
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:868: mate-screensaver] Error 1
make[3]: Leaving directory '/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src'
make[2]: *** [Makefile:723: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1/src'
make[1]: *** [Makefile:536: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-mate-screensaver-1.20.1.drv-0/mate-screensaver-1.20.1'
make: *** [Makefile:468: all] Error 2
builder for '/nix/store/c5bzj49wigvzskcyza7chhsfkbn0fpwq-mate-screensaver-1.20.1.drv' failed with exit code 2
```
