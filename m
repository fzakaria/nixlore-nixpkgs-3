From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ${pkg_install_dir}/share/pkgconfig does not in PKG_CONFIG_PATH
Date: Mon, 31 Oct 2016 19:35:08 +0000
Message-ID: <19886.c257396784@nixpkgs.nixlore.dev>
In-Reply-To: <19886@nixpkgs.nixlore.dev>
References: <19886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19886#issuecomment-257396784
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`PKG_CONFIG_PATH` is set by `pkgconfig`'s setup hook. When you simply add package to `systemPackages` this hook does not run, and this is intentional, AFAIU.

 If you want `eigen` to be seen by `pkg-config`, you can run: 

``` bash
$ nix-shell -p pkgconfig -p eigen
$ pkg-config --cflags eigen3
```
