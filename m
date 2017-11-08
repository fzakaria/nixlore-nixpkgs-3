From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 22:23:33 +0000
Message-ID: <31228.c342981195@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-342981195
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that patching ELF is a better fit for Meson than passing anything to linker, as it is more in line with Meson behavior and thus more transparent.

> I see the line in master: [...]

You are right, didn't notice it. Also, in reference to #31222: I couldn't reproduce this, even with the same Nixpkgs version. Here's what I've done:

```
$ git checkout 5cfd049a0304c807a2ed2f7d3cf55c23cd103305
$ nix-build ~/Projects/nixpkgs/ -A deja-dup
$ patchelf --print-rpath result/bin/.deja-dup-wrapped 
/nix/store/d9s2m4fs3m8ifngnkzmpik6li1yqy0z9-glib-2.54.1/lib:/nix/store/hn0h1dfhap9dm69ns6fjqicip05ripkh-gtk+3-3.22.24/lib:/nix/store/xy3ji59l92cnx0h7mmvdq89n8qcvrswv-gnome-online-accounts-3.24.2/lib:/nix/store/xfqarwirj8a0mhg81qmrn6sxhyrhb8c8-libpeas-1.18.0/lib:/nix/store/0dgfgx1xc7ymyicvxk85nxm7bma2kg3h-nautilus-3.24.2.1/lib:/nix/store/d6k1dpsa1f4yd8i1zsn7ymv1qpnwr0kp-libgpg-error-1.27/lib:/nix/store/jj2agpnlyv1km4p7d7gqh1z4k3lbjfsa-libsecret-0.18.5/lib:/nix/store/4pbw7113798fd5n7n1azfql3d6mcs7cm-atk-2.26.0/lib:/nix/store/m4bj2aya32k8jj93a81acj6ixwp82lh5-pango-1.40.12/lib:/nix/store/9x523zj53isj7wbnlq99z5xcn95m6p22-deja-dup-36.3/lib/deja-dup
$ result/bin/deja-dup 

** (org.gnome.DejaDup:16393): WARNING **: Error retrieving accessibility bus address: org.freedesktop.DBus.Error.ServiceUnknown: The name org.a11y.Bus was not provided by any .service files
```

> According to @dezdeg, the issue with patchelf breaking the binaries is actually caused by strip. Indeed, this patch seems to produce working binaries with dontStrip = true. Disabling stripping in all meson-built binaries does not sound like a good idea, though.

Well, we don't strip a lot of we could, at least not until #31025 gets merged.

I think this is the issue @dezgeg refers to: https://github.com/NixOS/patchelf/issues/10. If so, it should be fixed for practical purposes in https://github.com/NixOS/patchelf/pull/117. So, if you use `patchelfUnstable`, it should work.
