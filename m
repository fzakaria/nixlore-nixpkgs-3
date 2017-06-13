From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage: no matching package named `env_logger`
Date: Tue, 13 Jun 2017 15:13:30 +0000
Message-ID: <26555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26555
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi!
I am trying to package my application written in rust using the package buildRustPackage. 
The package won't build because It seems to miss the required version of env_logger from the registry.

here the full stack:

```
$nix-build --keep-failed /home/adfaure/Projects/datamove-nix -A 'batsim-rs'                                                           :( │drwx------    3 afaure users      4096 Mar 23 16:46 .config
                                                                                                                                                                     │drwxr-xr-x    8 afaure users      4096 Mar 22 16:34 evalys
these derivations will be built:                                                                                                                                     │-rw-r--r--    1 afaure users      2354 Mar 22 16:15 install.sh
  /nix/store/m7fyy2kyl7n2k5kzmk7911nz9riy9kgd-batsim-rs-fetch.drv                                                                                                    │-rw-------    1 afaure users        39 Mar 23 17:45 .lesshst
  /nix/store/1x4bx7c4x50l32q5dw224rkkbk9lgqky-batsim-rs.drv                                                                                                          │drwx------    3 afaure users      4096 Mar 22 16:54 .local
building path(s) ‘/nix/store/cqsji42mz2xavzg1v7mp596za64fapwk-batsim-rs-fetch’                                                                                       │-rw-r--r--    1 afaure users        31 Mar 24 09:48 Makefile
unpacking sources                                                                                                                                                    │-rw-r--r--    1 afaure users        52 Mar 22 16:18 .nix-channels
unpacking source archive /nix/store/089sdqxb0cm6s2ava1f1vhs9nak3jqyb-bat-rust-7167c6d                                                                                │drwxr-xr-x    2 afaure users      4096 Mar 23 16:02 .nix-defexpr
source root is bat-rust-7167c6d                                                                                                                                      │-rw-r--r--    1 afaure users       491 Mar 23 16:32 nix-jessie-x64-nfs.en
installing                                                                                                                                                           │v
Fetching /tmp/nix-build-batsim-rs-fetch.drv-7/bat-rust-7167c6d to /nix/store/cqsji42mz2xavzg1v7mp596za64fapwk-batsim-rs-fetch                                        │-rw-r--r--    1 afaure users 740547822 Mar 23 16:23 nix-jessie-x64-nfs.tg
Setting up git templatedir                                                                                                                                           │z
Using rust registry from /nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e                                                                 │drwxr-xr-x    9 afaure users      4096 Mar 22 16:25 nixpkgs
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future                             │lrwxrwxrwx    1 afaure users        29 Mar 22 16:18 .nix-profile -> /nix/
    Updating registry `file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e`                                                           │var/nix/profiles/default
    Updating registry `file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e`                                                           │-rw-r--r--    1 afaure users       156 Mar 27 16:43 OAR.1744689.stderr
    Updating registry `file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e`                                                           │-rw-r--r--    1 afaure users     49906 Mar 27 16:26 OAR.1744689.stdout
    Updating registry `file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e`                                                           │-rw-r--r--    1 afaure users        49 Mar 24 10:18 .profile
error: no matching package named `env_logger` found (required by `batsim`)                                                                                           │drwxr-xr-x    2 afaure users      4096 Mar 14 09:55 public
location searched: registry file:///nix/store/lajpclh3f92gn8d05yh0krl8hky71sq9-rustRegistry-2017-05-15-c73d61e                                                       │drwxr-xr-x   14 afaure users      4096 Mar 27 16:50 red-sched
version required: = 0.4.3                                                                                                                                            │-rw-r--r--    1 afaure users  99254350 Mar 27 16:51 res.tar
versions found: 0.4.2, 0.4.1, 0.4.0, ...                                                                                                                             │drwx------    2 afaure users      4096 Mar 20 11:01 .ssh
note: keeping build directory ‘/tmp/nix-build-batsim-rs-fetch.drv-7’                                                                                                 │-rwxr-xr-x    1 afaure users       390 Mar 27 10:43 start-rej.sh
builder for ‘/nix/store/m7fyy2kyl7n2k5kzmk7911nz9riy9kgd-batsim-rs-fetch.drv’ failed with exit code 101                                                              │drwxr-xr-x    3 afaure users      4096 Mar 20 10:36 .vim
cannot build derivation ‘/nix/store/1x4bx7c4x50l32q5dw224rkkbk9lgqky-batsim-rs.drv’: 1 dependencies couldn't be built                                                │-rw-------    1 afaure users      9117 Jun 13 15:16 .viminfo
error: build of ‘/nix/store/1x4bx7c4x50l32q5dw224rkkbk9lgqky-batsim-rs.drv’ failed  
```
### Steps to reproduce

Build this file with nix-build to reproduce.

 ```nix
{ stdenv, rustc, fetchgit, rustPlatform, makeWrapper } : 

with rustPlatform;

buildRustPackage rec {
  name = "batsim-rs";

  src = fetchgit {
    url = "https://gitlab.inria.fr/adfaure/bat-rust";
    rev ="7167c6dceaf3ce077d28bb3b35800158369c515c";
    sha256 = "0cx7jw0vyjrscz9b7ijmjm7m87m37zn5ix29z5qgw5kik956qngx";
  };

  depsSha256 = "1qq2fpjg1wfb7z2s8p4i2aw9swcpqsp9m5jmhbyvwnd281ag4z6a";

  meta = with stdenv.lib; {
    description = "Rust api for the batsim simulator.";
    homepage    = https://github.com/oar-team/batsim;
    platforms   = platforms.unix;

    longDescription = ''
      Batsim is a Batch Scheduler Simulator that uses SimGrid as the platform simulator. batsim rs allows writing scheduler for the batsim project.
    '';
  };  
}
```
## Technical details

* System:  NixOS: 17.09pre108553.0011f9065a (Hummingbird)
   
* Nix version: (run `nix-env --version`): nix-env (Nix) 1.11.9 

* Nixpkgs version:  17.09pre108553.0011f9065a
* Sandboxing enabled: build-use-sandbox = false 

Any help would be appreciated! Thanks very much!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26555
