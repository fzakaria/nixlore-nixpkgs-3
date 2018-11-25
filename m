From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opengl:/run/opengl-driver/lib/dri directory not generated
Date: Sun, 25 Nov 2018 11:00:37 +0000
Message-ID: <41392.c441431861@nixpkgs.nixlore.dev>
In-Reply-To: <41392@nixpkgs.nixlore.dev>
References: <41392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41392#issuecomment-441431861
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cheese 
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory
failed to load driver: i965
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory
failed to load driver: kms_swrast
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory
failed to load swrast driver
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory
failed to load driver: i965
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory
failed to load driver: kms_swrast
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory
failed to load swrast driver

(cheese:4964): GLib-CRITICAL **: 11:59:02.310: g_strsplit: assertion 'string != NULL' failed
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/i965_dri.so: cannot open shared object file: No such file or directory
failed to load driver: i965
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/kms_swrast_dri.so: cannot open shared object file: No such file or directory
failed to load driver: kms_swrast
gbm: failed to open any driver (search paths /run/opengl-driver/lib/dri)
gbm: Last dlopen error: /run/opengl-driver/lib/dri/swrast_dri.so: cannot open shared object file: No such file or directory
failed to load swrast driver

(cheese:4964): GLib-CRITICAL **: 11:59:02.311: g_strsplit: assertion 'string != NULL' failed

(cheese:4964): Clutter-CRITICAL **: 11:59:02.311: Unable to initialize Clutter: Impossibile inizializzare il backend Clutter: nessun driver trovato.

** (cheese:4964): ERROR **: 11:59:02.311: cheese-application.vala:86: Unable to initialize libcheese-gtk
[1]    4964 trace trap  cheese
$ ls /run/opengl-driver/lib/dri                               
i965_drv_video.la  i965_drv_video.so
```


 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2pre6526_9f99d624`
 - channels(root): `"nixpkgs-19.03pre159472.80738ed9dc0"`
 - channels(pasquale): `"nixpkgs-19.03pre153701.46651b82b87"`
 - nixpkgs: `/home/pasquale/.nix-defexpr/channels/nixpkgs`
