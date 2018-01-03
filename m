From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uwsgi php plugin build failure: cannot find -lmariadb
Date: Wed, 03 Jan 2018 23:06:23 +0000
Message-ID: <33400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33400
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the uwsgi php plugin on master 25aff92280d3a416210836af6cdae9cf1b242270:

`nix-build -E 'with import ./. {}; uwsgi.override { plugins=[ "php" ]; }'`

fails with "cannot find -lmariadb":
```
############## end of uWSGI configuration #############
total build time: 18 seconds
*** uWSGI is ready, launch it with ./uwsgi ***
/nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/ld: cannot find -lmariadb
collect2: error: ld returned 1 exit status
using profile: buildconf/nixos.ini
detected include path: ['/nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/include', '/nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/include', '/nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/lib/gcc/x86_64-unknown-linux-gnu/6.4.0/include-fixed', '/nix/store/p2bkk31685y6b4l30bp9961g6kd133wd-glibc-2.26-115-dev/include']
*** uWSGI building and linking plugin plugins/php ***
[gcc] /nix/store/rnhz0f8zpcxp3qig4cxi2zy50ci9vj81-uwsgi-2.0.15/lib/uwsgi/php_plugin.so
*** unable to build php plugin ***
builder for ‘/nix/store/f72d9lk544ixwp0cdx1cnwvd63965gys-uwsgi-2.0.15.drv’ failed with exit code 1
error: build of ‘/nix/store/f72d9lk544ixwp0cdx1cnwvd63965gys-uwsgi-2.0.15.drv’ failed
```

The plugin depends on php-embed which builds fine as `/nix/store/yznfx91x5rh8ffqfc7q56cna9f9m0fp4-php-7.1.11`. The failure seems to be a side effect of 18.03 MariaDB changes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33400
