From: "plan5" <plan5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Wed, 03 Jun 2026 14:56:02 +0000
Message-ID: <34638.c4613705175@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-4613705175
X-GitHub-Login: plan5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> [@juselius](https://github.com/juselius) working config, no rebuilds required:
> 
> { config, lib, pkgs, ... }:
> {
>     # Remove this once https://github.com/NixOS/nixpkgs/issues/34638 is resolved
>     # The TL;DR is: the kernel calls out to the hard-coded path of
>     # /sbin/request-key as part of its CIFS auth process, which of course does
>     # not exist on NixOS due to the usage of Nix store paths.
>     system.activationScripts.symlink-requestkey = ''
>       if [ ! -d /sbin ]; then
>         mkdir /sbin
>       fi
>       ln -sfn /run/current-system/sw/bin/request-key /sbin/request-key
>     '';
>     # request-key expects a configuration file under /etc
>     environment.etc."request-key.conf" = {
>       text = let
>         upcall = "${pkgs.cifs-utils}/bin/cifs.upcall";
>         keyctl = "${pkgs.keyutils}/bin/keyctl";
>       in ''
>         #OP     TYPE          DESCRIPTION  CALLOUT_INFO  PROGRAM
>         # -t is required for DFS share servers...
>         create  cifs.spnego   *            *             ${upcall} -t %k
>         create  dns_resolver  *            *             ${upcall} %k
>         # Everything below this point is essentially the default configuration,
>         # modified minimally to work under NixOS. Notably, it provides debug
>         # logging.
>         create  user          debug:*      negate        ${keyctl} negate %k 30 %S
>         create  user          debug:*      rejected      ${keyctl} reject %k 30 %c %S
>         create  user          debug:*      expired       ${keyctl} reject %k 30 %c %S
>         create  user          debug:*      revoked       ${keyctl} reject %k 30 %c %S
>         create  user          debug:loop:* *             |${pkgs.coreutils}/bin/cat
>         create  user          debug:*      *             ${pkgs.keyutils}/share/keyutils/request-key-debug.sh %k %d %c %S
>         negate  *             *            *             ${keyctl} negate %k 30 %S
>       '';
>     };
>     environment.systemPackages = with pkgs; [
>       # Doesn't *need* to be in the system profile for this to work, but we
>       # want it installed so that e.g. the man pages are available
>       cifs-utils
>       # This *does* need to be installed in the system profile, as we link to
>       # it there in the symlink-requestkey activation script defined above
>       keyutils
>     ];
> }

This stopped working for me beginning with NixOS 26.05.

The binary for cifs.upcall isn't correctly referenced anymore this way. The binary is located at 
`/nix/store/...-cifs-utils-7.5-bin/bin/cifs.upcall` while `${pkgs.cifs-utils}/bin/cifs.upcall` points to 
`/nix/store/...-cifs-utils-7.5/bin/cifs.upcall` which doesn't exist. 

I don't yet understand why another directory for cifs-utils is created...

I fixed it by replacing 
>         upcall = "${pkgs.cifs-utils}/bin/cifs.upcall";
with 
>        upcall = "/run/current-system/sw/bin/cifs.upcall";
