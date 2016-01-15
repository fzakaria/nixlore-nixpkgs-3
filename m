From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox broken with new wrapper regime
Date: Fri, 15 Jan 2016 11:59:25 +0000
Message-ID: <12403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12403
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, #12299 seems to have broken firefox.  If I attempt to install using an up-to-date nixpkgs repo, I get:

```
~/src/nixpkgs $ nix-env --attr --file ~/src/nixpkgs --install --option binary-caches http://hydra.nixos.org/ firefox
installing ‘firefox-43.0.4’
these derivations will be built:
  /nix/store/3zjdfaqq9r0kl6qm66w8rnfg87n5y1jb-firefox-unwrapped-43.0.4.drv
  /nix/store/q6b1jkbjnn8234lr4kfp1fd4xbj3n78x-firefox-43.0.4.drv
building path(s) ‘/nix/store/slz10d8xhnqyd8iy4xl5kp3gxyh901j3-firefox-unwrapped-43.0.4’
unpacking sources
unpacking source archive /nix/store/l9a978zq6mlx5bmp91xzcpcxbk8y670i-firefox-43.0.4.source.tar.xz
source root is firefox-43.0.4
patching sources
configuring
configure flags: --prefix=/nix/store/slz10d8xhnqyd8iy4xl5kp3gxyh901j3-firefox-unwrapped-43.0.4 --enable-application=browser --disable-javaxpcom --with-system-jpeg --with-system-zlib --with-system-bz2 --with-system-nspr --with-system-nss --with-system-libevent --with-system-libvpx --with-system-png --with-system-icu --enable-system-ffi --enable-system-hunspell --enable-system-pixman --enable-system-sqlite --enable-gstreamer --enable-startup-notification --enable-content-sandbox --disable-content-sandbox-reporter --disable-crashreporter --disable-tests --disable-necko-wifi --disable-installer --disable-updater --enable-jemalloc --disable-gconf --disable-debug --enable-release --enable-optimize --enable-strip 
/nix/store/9ndszsw5gziw31xx9d9bc3bfxk1x5bmm-stdenv/setup: line 660: --prefix=/nix/store/slz10d8xhnqyd8iy4xl5kp3gxyh901j3-firefox-unwrapped-43.0.4: No such file or directory
builder for ‘/nix/store/3zjdfaqq9r0kl6qm66w8rnfg87n5y1jb-firefox-unwrapped-43.0.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/q6b1jkbjnn8234lr4kfp1fd4xbj3n78x-firefox-43.0.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/q6b1jkbjnn8234lr4kfp1fd4xbj3n78x-firefox-43.0.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12403
