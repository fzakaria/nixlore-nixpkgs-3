From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 08 Nov 2017 18:07:15 +0000
Message-ID: <31150.c342904062@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-342904062
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, here is what I get on my machine:
```
pe@marcelle> nix-shell -I nixpkgs=/path/to/nixpkgs -p carnix                                                                                     ~
these paths will be fetched (0.52 MiB download, 2.50 MiB unpacked):
  /nix/store/7d2n5xg70kfxillr3zlkv83fkdra765k-bash-4.4-p12-dev
  /nix/store/bc201vqw13ggkx3b39mgk5sv35jigcgm-bash-4.4-p12-man
  /nix/store/cmw3l0a5aa04ij4hpq6cgqxlyczngviv-stdenv
  /nix/store/cymwcd842w20zv5mjlfp5mgmym0l24aw-bash-4.4-p12-doc
  /nix/store/d012n9nnn9f28ir8pba0i53pmvsdd488-bash-4.4-p12-info
fetching path ‘/nix/store/cymwcd842w20zv5mjlfp5mgmym0l24aw-bash-4.4-p12-doc’...
fetching path ‘/nix/store/d012n9nnn9f28ir8pba0i53pmvsdd488-bash-4.4-p12-info’...
fetching path ‘/nix/store/bc201vqw13ggkx3b39mgk5sv35jigcgm-bash-4.4-p12-man’...
fetching path ‘/nix/store/7d2n5xg70kfxillr3zlkv83fkdra765k-bash-4.4-p12-dev’...

*** Downloading ‘https://cache.nixos.org/nar/04dzl4jlhxhisiby9lyw2k6q2w5ns3xy1h6gfdc14qn649lshy2f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/d012n9nnn9f28ir8pba0i53pmvsdd488-bash-4.4-p12-info’...

*** Downloading ‘https://cache.nixos.org/nar/08di0250slfpvsfhm47fy4k6c5a745l0i4ywwjxkikbbq6j8yv9z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/bc201vqw13ggkx3b39mgk5sv35jigcgm-bash-4.4-p12-man’...

*** Downloading ‘https://cache.nixos.org/nar/07n6wnnsa7c2vv42qbvgjc7brnwnsypgyc9lssvzl714cwn6nr1w.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cymwcd842w20zv5mjlfp5mgmym0l24aw-bash-4.4-p12-doc’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 88800  100 88800    0     0  88800      0  0:00:01 --:--:--  0:00:01 1445k

fetching path ‘/nix/store/cmw3l0a5aa04ij4hpq6cgqxlyczngviv-stdenv’...
100  107k  100  107k    0     0   107k      0  0:00:01 --:--:--  0:00:01 1563k


*** Downloading ‘https://cache.nixos.org/nar/0vil26j00v8ad95z94pnf1xax0qrzwn4pw70i7djbdy4kr4x9224.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/7d2n5xg70kfxillr3zlkv83fkdra765k-bash-4.4-p12-dev’...
100  271k  100  271k    0     0   271k      0  0:00:01 --:--:--  0:00:01 3014k
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 54312  100 54312    0     0  54312      0  0:00:01 --:--:--  0:00:01  841k


*** Downloading ‘https://cache.nixos.org/nar/1ipcndrdj9jc4nkfv6kpg3cl316crmpdh7sxfrm3w0lx140x5gf7.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/cmw3l0a5aa04ij4hpq6cgqxlyczngviv-stdenv’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  9188  100  9188    0     0   9188      0  0:00:01 --:--:--  0:00:01  289k


[nix-shell:~]$ carnix
error: The following required arguments were not provided:
    <LOCKFILE>

USAGE:
    carnix [OPTIONS] <LOCKFILE>

For more information try --help

[nix-shell:~]$ 
```
