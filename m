From: "neilvyas" <neilvyas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: pip collision
Date: Tue, 02 May 2017 01:36:50 +0000
Message-ID: <19327.c298476243@nixpkgs.nixlore.dev>
In-Reply-To: <19327@nixpkgs.nixlore.dev>
References: <19327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19327#issuecomment-298476243
X-GitHub-Login: neilvyas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I'm new to nix (and I'm on macOS), and I'm getting a similar issue on the updated nixpkgs unstable channel. I'm trying to have a version of pip available globally on my system because I work on plenty of analytics/data-science workflows that don't live inside packages and such, so it's nice to have just a global pip. (If this is an unsupported workflow, I'm happy to just change it and make a packaged location where analysis happens.)

In particular, I

- tried to find a version of pip to install, and got confused by the differences between `python27Packages` and `python2.7-<xyz>`
- tried installing pip for python2.7, which failed with a collision with pip3
- tried installing the bootstrapped pip after reading this, which failed similarly

I followed the diffs here and tried installing the bootstrapped- one instead, but it failed for the same reason.

any help would be appreciated!

here's the traceback corresponding to the above steps:
```sh
dotfiles* new-nix-config nix-env -qaP | grep -i pip                                                                                                                                                                                                                                                                                                                    (1) (1s 281ms) 
django-pipeline-1.3.27
django-pipeline-1.3.27
lesspipe-1.82
libpipeline-1.4.1
ocaml-pipebang-110.01.00
ocaml-ppx_pipebang-113.33.03
perl-IO-Pipely-0.005
pipes-1.2.0
python2.7-apipkg-1.4
python2.7-bootstrapped-pip-9.0.1
python2.7-django-pipeline-1.5.1
python2.7-pip-9.0.1
python2.7-pip-tools-1.8.1rc3
python3.5-apipkg-1.4
python3.5-bootstrapped-pip-9.0.1
python3.5-django-pipeline-1.5.1
python3.5-pip-9.0.1
python3.5-pip-tools-1.8.1rc3
spiped-1.5.0

dotfiles* new-nix-config nix-env -i python2.7-pip-9.0.1                                                                                                                                                                                                                                                                                                                  (3s 792ms) 
installing ‘python2.7-pip-9.0.1’
building path(s) ‘/nix/store/nggmp8xbsh6h8fbzcg1lzgr8g566b90c-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/dhyz6vf2jjq89gdvawy0i5fy7wak722s-python3-3.5.3/bin/pip’ and ‘/nix/store/6ahpsjb5r9a7d0pplwn2ykaq9fmbdzq4-python2.7-pip-9.0.1/bin/pip’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/mvr62799cv7xdk9hgsc8nzyxywdcs227-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/mvr62799cv7xdk9hgsc8nzyxywdcs227-user-environment.drv’ failed

dotfiles* new-nix-config nix-env -qaP python2.7-pip-9.0.1 --description                                                                                                                                                                                                                                                                                              (100) (4s 106ms) 
python2.7-pip-9.0.1  The PyPA recommended tool for installing Python packages

dotfiles* new-nix-config nix-env -i python2.7-bootstrapped-pip-9.0.1                                                                                                                                                                                                                                                                                                     (3s 973ms) 
installing ‘python2.7-bootstrapped-pip-9.0.1’
these paths will be fetched (0.97 MiB download, 5.07 MiB unpacked):
  /nix/store/p6hf4pw0y796lim71lyz84ijlkdrsm7r-python2.7-bootstrapped-pip-9.0.1
fetching path ‘/nix/store/p6hf4pw0y796lim71lyz84ijlkdrsm7r-python2.7-bootstrapped-pip-9.0.1’...

*** Downloading ‘https://cache.nixos.org/nar/156yp7lnhlsgqkb0k8lw55wzpb1081zsvdhjgvz4zan2d76cnd53.nar.xz’ to ‘/nix/store/p6hf4pw0y796lim71lyz84ijlkdrsm7r-python2.7-bootstrapped-pip-9.0.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  992k  100  992k    0     0   582k      0  0:00:01  0:00:01 --:--:--  583k

building path(s) ‘/nix/store/k40scyji038s2y7pgn68vz258bjxxylq-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/p6hf4pw0y796lim71lyz84ijlkdrsm7r-python2.7-bootstrapped-pip-9.0.1/bin/pip’ and ‘/nix/store/dhyz6vf2jjq89gdvawy0i5fy7wak722s-python3-3.5.3/bin/pip’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/a4fhbrid1xva1avqw47hq5c4ywjjqa0q-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/a4fhbrid1xva1avqw47hq5c4ywjjqa0q-user-environment.drv’ failed

dotfiles* new-nix-config nix-env --set-flag priority 20 python2.7-pip-9.0.1                                                                                                                                                                                                                                                                                      (100) (6s 585ms) 
error: selector ‘python2.7-pip-9.0.1’ matches no derivations
```
