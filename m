From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: 2018-07-01 -> 2020-02-15
Date: Sun, 12 Apr 2020 12:45:16 +0000
Message-ID: <83711.c612608793@nixpkgs.nixlore.dev>
In-Reply-To: <83711@nixpkgs.nixlore.dev>
References: <83711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83711#issuecomment-612608793
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the actual way to load libfive into guile on this? This is all I can get:

```
$ nix-shell -I nixpkgs=~/nixpkgs -p libfive

[nix-shell:~]$ guile
GNU Guile 2.2.6
Copyright (C) 1995-2019 Free Software Foundation, Inc.

Guile comes with ABSOLUTELY NO WARRANTY; for details type `,show w'.
This program is free software, and you are welcome to redistribute it
under certain conditions; type `,show c' for details.

Enter `,help' for help.
scheme@(guile-user)> (load-extension "libfive-guile" "scm_init_libfive_modules")
ERROR: In procedure load-extension:
In procedure dynamic-link: file: "libfive-guile", message: "file not found"

Entering a new prompt.  Type `,bt' for a backtrace or `,q' to continue.
scheme@(guile-user) [1]> 
```
