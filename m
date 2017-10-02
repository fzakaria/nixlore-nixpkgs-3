From: "zzamboni" <zzamboni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 1.9.5 -> 2.0.0
Date: Mon, 02 Oct 2017 10:14:53 +0000
Message-ID: <30017.c333494500@nixpkgs.nixlore.dev>
In-Reply-To: <30017@nixpkgs.nixlore.dev>
References: <30017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30017#issuecomment-333494500
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging - unfortunately I still see the warnings. I am testing this on Darwin (macOS 10.12.6).

There seems to be some problem with linking some of the libraries. For example, the symlink created for libffi is broken:

```
file /nix/store/ciazr0b6ms2blnsli9p92g7axkjqdxyx-vagrant-2.0.0/embedded/lib/libffi.so.6 
/nix/store/ciazr0b6ms2blnsli9p92g7axkjqdxyx-vagrant-2.0.0/embedded/lib/libffi.so.6: broken symbolic link to /nix/store/yx68gbvss8sy0wl2bqi1xc4qqk3prip3-libffi-3.2.1/lib/libffi.so.6
```

Library files in Darwin have extension `.dylib`:

```
ls /nix/store/yx68gbvss8sy0wl2bqi1xc4qqk3prip3-libffi-3.2.1/lib
libffi.6.dylib	libffi.dylib  libffi.la
```

However, simply changing the `ln -s` command at [line 120](https://github.com/zzamboni/nixpkgs/blob/eb8e0eb3520e9f8b45726d382d70670b731a130d/pkgs/development/tools/vagrant/default.nix#L120) doesn't fix it.

Any ideas? I'm afraid I'm still too inexperienced at writing Nix packages to be able to debug this.
