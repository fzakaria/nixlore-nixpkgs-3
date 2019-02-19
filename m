From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: break with a proper error if one path is actually a file
Date: Tue, 19 Feb 2019 08:55:44 +0000
Message-ID: <55372.c465044529@nixpkgs.nixlore.dev>
In-Reply-To: <55372@nixpkgs.nixlore.dev>
References: <55372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55372#issuecomment-465044529
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see
```
builder for '/nix/store/q414ay3n4g7302dhi4hkpry2b7d6hmyf-libxml2+py-2.9.9.drv' failed with exit code 2; last 1 log lines:
  Path /nix/store/vdpzi7q32nkkr6bmka7cwhlr5p26pga1-libxml2-2.9.9-dev/bin/xml2-config is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/hafzskpwv85wsz1f8c2ps6n5a87khac7-builder.pl line 88.
builder for '/nix/store/v7xm7yirw3i766d7d112shcsfxcbi5q3-python3-3.7.2-env.drv' failed with exit code 2; last 1 log lines:
  Path /nix/store/0wfymf0b22n9vjdqds4531d76zcv7cyi-python3-3.7.2/lib/libpython3.7m.so is a file and can't be merged into an environment using pkgs.buildEnv! at /nix/store/hafzskpwv85wsz1f8c2ps6n5a87khac7-builder.pl line 88.
```
I'm not sure if there are more; Hydra will show in time.
