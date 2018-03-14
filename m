From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_gnome3:_3.26_=E2=86=92_3.28?=
Date: Wed, 14 Mar 2018 02:36:23 +0000
Message-ID: <36893.c372885235@nixpkgs.nixlore.dev>
In-Reply-To: <36893@nixpkgs.nixlore.dev>
References: <36893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36893#issuecomment-372885235
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gets `glib-networking` building (though will probably fail on darwin): https://github.com/hedning/nixpkgs/commit/086f460d4a93a3b5a417ea98eedbb54d8cbc1993 

Three problems I encountered:
1. meson will try to look for certificates at build time
2. ninja will try to install `libgiognutls.so` to `/nix/store/*glib-*/lib/gio/modules/`
3. `--without-ca-certificates` doesn't exist anymore

I worked around 1. and 2. with patches that hardcode the certificate path and install `libgiognutls.so` to `$out/lib/gio/modules`. This makes the build successful, though not sure if it's actually correct. Added `p11_kit` as I didn't get it building without it.

Not sure how to replicate `--without-ca-certificates` on darwin, unsetting `ca_certificates_path` might work though.
