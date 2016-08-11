From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: fix etc priority
Date: Thu, 11 Aug 2016 08:41:35 +0000
Message-ID: <16730.c239103617@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730#issuecomment-239103617
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added 2 commits.

### fontconfig module: respect upstream definitions

This keep upstream `50-user.conf` and `51-local.conf` files.
`51-local.conf` load the `/etc/font/local.conf` file.

`/etc/font/local.conf` content is automatically generated with the contents of the new `localConf` module option.

`localConf` can be used for any global fontconfig setting that cannot be set via other module options.

The module default fonts configuration priority as been moved to 52, with a lower priority than upstream user (50) and local (51) configuration files.

### fontconfig-ultimate: fix wqy-zenhei-sharp priority

A file from fontconfig-ultimate font patch set, wqy-zenhei-sharp, has wrong priority (43) and set default fonts with a higher priority than any "alternate config file loading" files making `defaultFont` settings meaningless. 

This minor patch fix the file priority so `defaultFonts` settings work as expected.
