From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theme is broken on several tabs of systemsettings5
Date: Sun, 16 Feb 2020 18:52:56 +0000
Message-ID: <79713.c586739836@nixpkgs.nixlore.dev>
In-Reply-To: <79713@nixpkgs.nixlore.dev>
References: <79713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79713#issuecomment-586739836
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few things which strike me as weird...
`kcmshell5 kscreen` complains about not being able to find `kcm_kscreen.so` and hints at a probably misconfigured `$QT_PLUGIN_PATH` environment variable, but the paths displayed after the error message don't seem to originate from the values in `$QT_PLUGIN_PATH`.

`kcmshell5 kscreen` seems to be right, that none of the printed paths contains `kcm_kscreen.so`:
```
$ kcmshell5 kscreen 1>/dev/null 2>&1 | grep 'Plugin search paths are' | cut -d\( -f2 | cut -d\) -f1 | sed -e 's|, |\n|g' | sed -e 's|^"||g' -e 's|"$||g' | xargs -I {} find {}/ -type f -name kcm_kscreen.so
find: ‘/run/wrappers/lib/qt-5.12.6/plugins/’: No such file or directory
find: ‘/home/eliasp/.nix-profile/lib/qt-5.12.6/plugins/’: No such file or directory
find: ‘/etc/profiles/per-user/eliasp/lib/qt-5.12.6/plugins/’: No such file or directory
find: ‘/nix/var/nix/profiles/default/lib/qt-5.12.6/plugins/’: No such file or directory
```

The same goes for `$QT_PLUGIN_PATH` - none of the entries seems to provide `kcm_kscreen.so`:
```
$ echo $QT_PLUGIN_PATH | sed 's|:|\n|g' | sort | xargs -I {} find {}/ -type f -name kcm_kscreen.so
find: ‘/etc/profiles/per-user/eliasp/lib/kde4/plugins/’: No such file or directory
find: ‘/etc/profiles/per-user/eliasp/lib/qt4/plugins/’: No such file or directory
find: ‘/home/eliasp/.nix-profile/lib/kde4/plugins/’: No such file or directory
find: ‘/home/eliasp/.nix-profile/lib/qt4/plugins/’: No such file or directory
find: ‘/nix/var/nix/profiles/default/lib/kde4/plugins/’: No such file or directory
find: ‘/nix/var/nix/profiles/default/lib/qt4/plugins/’: No such file or directory
find: ‘/run/current-system/sw/lib/kde4/plugins/’: No such file or directory
find: ‘/run/current-system/sw/lib/qt4/plugins/’: No such file or directory
```

Looking at `/nix/store`, the following possible matches are currently present:
```
find /nix/store/*-kscreen-*/lib/qt-*/plugins/ -type f -name kcm_kscreen.so  
/nix/store/17iyjhqrgxq63wmzz76vp9q3b9x2lg3p-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/24vyflvrgxi5h5mxlbgcncskmanj1381-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/2jp445v9xr214wgb3rjh4ix1xmy2ysr3-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/53w8y9xj5rvlz9rq5hmlh9alqdcgi69w-kscreen-5.14.5/lib/qt-5.12/plugins/kcm_kscreen.so
/nix/store/5m7zscnx24777xzj9zi26q4pfgplrxhi-kscreen-5.16.5/lib/qt-5.12.3/plugins/kcm_kscreen.so
/nix/store/8a3mwspiivlb6w08srjj4l4517m74f6g-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/djyvdkqxnj8j044lnnwvcixq15qb44k5-kscreen-5.17.5/lib/qt-5.12.6/plugins/kcms/kcm_kscreen.so
/nix/store/f5n1ybbzjrnllfiv8rvmr4z884znxkra-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/i7gilrkxnvmp7g0njg8bv5g9w2g6yic5-kscreen-5.14.5/lib/qt-5.12/plugins/kcm_kscreen.so
/nix/store/k7q9g6l0qd13dbqa0h35ffmwfg11apg2-kscreen-5.16.5/lib/qt-5.12.5/plugins/kcm_kscreen.so
/nix/store/nplwcwlgiw0dmh70qvakqcghvkis1nh4-kscreen-5.14.5/lib/qt-5.12/plugins/kcm_kscreen.so
/nix/store/rlm403l4qnb2y4cwfrnjvcvyga2vy5w6-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/wcixgs1y0xkap5am9k47jq1zjv2bqqnr-kscreen-5.16.5/lib/qt-5.12.5/plugins/kcm_kscreen.so
/nix/store/xw2avh713pa6gxpfpz4mhq8sgid5cylf-kscreen-5.14.5/lib/qt-5.12/plugins/kcm_kscreen.so
/nix/store/y34p9zp8q677qs5n26y9ax0kxba20ypj-kscreen-5.16.5/lib/qt-5.12.6/plugins/kcm_kscreen.so
/nix/store/y97p4yqkxyyc0yqlc1n2cpwcw22z4n0h-kscreen-5.14.5/lib/qt-5.12/plugins/kcm_kscreen.so
```

- Where do the outdated paths in `kcmshell5` and `$QT_PLUGIN_PATH` come from? Some of those don't even exist and nothing in my user's profile seems to add them!
- Why is there a mismatch between the path built-in to `kcmshell5` and `$QT_PLUGIN_PATH`?
