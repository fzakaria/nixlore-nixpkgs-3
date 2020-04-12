From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 2018-07-01 -> 2020-02-15
Date: Sun, 12 Apr 2020 17:28:20 +0000
Message-ID: <83711.c612649471@nixpkgs.nixlore.dev>
In-Reply-To: <83711@nixpkgs.nixlore.dev>
References: <83711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83711#issuecomment-612649471
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately you'll have to use an absolute path currently, e.g.
```
(load-extension (string-append (getenv "LIBFIVE") "/lib/libfive-guile.so") "scm_init_libfive_modules")
```
where in your `shell.nix` you have `LIBFIVE = libfive;` (or lower-case it and `inherit libfive;`).

The proper way to do this would be to have e.g. a file `libfive/modules.scm` that does the `load-extension` https://www.gnu.org/software/guile/manual/html_node/Modules-and-Extensions.html#index-extensiondir-1, I'll suggest that to upstream because currenly even libraries using libfive-guile have to do something similar: https://gitlab.com/kavalogic-inc/inspekt3d/-/blob/master/inspekt3d/library.scm#L21-22
