From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing make
Date: Sun, 05 May 2019 21:53:35 +0000
Message-ID: <60997.c489466658@nixpkgs.nixlore.dev>
In-Reply-To: <60997@nixpkgs.nixlore.dev>
References: <60997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60997#issuecomment-489466658
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps the attribute you want is `gnumake`?
```
[nix-shell:~]$ nix search gnumake
* nixpkgs.gnumake (gnumake)
  A tool to control the generation of non-source files from sources
[nix-shell:~]$ nix-shell -p gnumake
[nix-shell:~]$ make --version
GNU Make 4.2.1
Built for x86_64-pc-linux-gnu
Copyright (C) 1988-2016 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

```
