From: "j1r1k" <j1r1k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Tue, 14 Jun 2016 17:11:31 +0000
Message-ID: <15970.c225950025@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-225950025
X-GitHub-Login: j1r1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firejail currently does not support symbolic link in place of `/etc/pulse/client.conf`.

I have created an issue asking about it in [netblue30/firejail project](https://github.com/netblue30/firejail) (see netblue30/firejail#571).

Following override hot-fixes the problem (at least for version 0.9.38) for me (last line is added by the override)

```
packageOverrides = pkgs: {
    firejail = pkgs.lib.overrideDerivation pkgs.firejail (old: {
      preConfigure = ''
         sed -e 's@/bin/bash@${pkgs.stdenv.shell}@g' -i $( grep -lr /bin/bash .)
         sed -e "s@/bin/cp@$(which cp)@g" -i $( grep -lr /bin/cp .)
         sed -e '/void fs_var_run(/achar *vrcs = get_link("/var/run/current-system")\;' -i ./src/firejail/fs_var.c
         sed -e '/ \/run/iif(vrcs!=NULL){symlink(vrcs, "/var/run/current-system")\;free(vrcs)\;}' -i ./src/firejail/fs_var.c
         sed -e '107,110d' -i ./src/firejail/pulseaudio.c
       '';
        });
      };
```
