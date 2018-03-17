From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Sat, 17 Mar 2018 21:35:09 +0000
Message-ID: <36893.c373954331@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-373954331
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still no idea how the `install_dir` managed to work, questioning my sanity.

I did find why the problem is happening, though:

The `((?:(?:\/nix\/store(?:\/[^\/\n]*)+)|(?<=\/))(?:libgweather-3[^A-Za-z0-9_-][^\s\(\)]*))` regex matches
```
libgweather-3.so.15 => /build/libgweather-3.28.0/build/libgweather/libgweather-3.so.15 (0x00007ffff7bae000)
                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
```
`((?:(?:\/nix\/store(?:\/[^\/\n]*)+)|(?<=\/))(?:libgnome-shell[^A-Za-z0-9_-][^\s\(\)]*))` regex correctly matches
```
libgnome-shell.so => /build/gnome-shell-3.28.0/build/src/libgnome-shell.so (0x00007ffff798f000)
^^^^^^^^^^^^^^^^^
```
Changing the regex to `((?:(?:\/nix\/store(?:\/[^\/\n]*)+)|(?<!\/))(?:libgweather-3[^A-Za-z0-9_-][^\s\(\)]*))` should [fix the issue](https://regexr.com/3mdr0) but it might not work for non-GNU `ldd` – see, for example, the output of [`otool -L`](https://matthew-brett.github.io/docosx/mac_runtime_link.html#using-otool-l-to-show-linked-library-locations) or [OpenBSD’s implementation](https://github.com/Gallopsled/pwntools/issues/185).
