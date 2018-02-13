From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz: set CONFIG_SHELL to /bin/sh, fix retained reference to bootstrap
Date: Tue, 13 Feb 2018 13:46:09 +0000
Message-ID: <34916.c365270790@nixpkgs.nixlore.dev>
In-Reply-To: <34916@nixpkgs.nixlore.dev>
References: <34916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34916#issuecomment-365270790
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allright, I see some progress. I've tried `nix-build --check -K` and then `diffoscope` on resulting outputs. Now I see like this:
```
--- /nix/store/khh0hwhrzpmjb5fijxrcm0s1iapkl9jg-xz-5.2.3-bin
+++ /nix/store/khh0hwhrzpmjb5fijxrcm0s1iapkl9jg-xz-5.2.3-bin.check
├── bin
│ ├── xzdiff
│ │ @@ -1,8 +1,8 @@
│ │ -#!/bin/sh
│ │ +#!/nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/sh
│ │  
│ │  # Copyright (C) 1998, 2002, 2006, 2007 Free Software Foundation
│ │  # Copyright (C) 1993 Jean-loup Gailly
│ │  
│ │  # Modified for XZ Utils by Andrew Dudman and Lasse Collin.
│ │  
```
