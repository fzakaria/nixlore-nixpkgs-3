From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cracklib "error loading dictionary"
Date: Mon, 13 Jul 2020 05:10:12 +0000
Message-ID: <56179.c657361618@nixpkgs.nixlore.dev>
In-Reply-To: <56179@nixpkgs.nixlore.dev>
References: <56179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56179#issuecomment-657361618
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work on nixos-unstable:
```ShellSession
$ nix-shell -I nixpkgs=$PWD -p cracklib --run 'echo "password" | cracklib-check'
password: it is based on a dictionary word
$ nix-shell -I nixpkgs=$PWD -p libpwquality --run 'pwscore <<<"password"'
Password quality check failed:
 The password fails the dictionary check - it is based on a dictionary word
$ ls -l $(nix-build -A cracklib)/share/cracklib
total 9536
-r--r--r-- 1 root root     360 Jan  1  1970 cracklib.magic
-r--r--r-- 1 root root  492822 Jan  1  1970 cracklib-small
-r--r--r-- 1 root root    1024 Jan  1  1970 pw_dict.hwm
-r--r--r-- 1 root root 8779387 Jan  1  1970 pw_dict.pwd
-r--r--r-- 1 root root  478024 Jan  1  1970 pw_dict.pwi
```
