From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_file_=E2=80=98nixpkgs/nixos=E2=80=99_was_not_found_i?= =?utf-8?q?n_the_Nix_search_path_(add_it_using_$NIX=5FPATH_or_-I)?=
Date: Wed, 30 Aug 2017 19:45:55 +0000
Message-ID: <28763.c326098502@nixpkgs.nixlore.dev>
In-Reply-To: <28763@nixpkgs.nixlore.dev>
References: <28763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28763#issuecomment-326098502
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@nixos:~]# nixos-version
17.03.1700.51a83266d1 (Gorilla)
[root@nixos:~]# nix-env --version
nix-env (Nix) 1.11.13
[root@nixos:~]# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
warning: Nix search path entry ‘/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs’ does not exist, ignoring
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I)
[root@nixos:~]# grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false
```
