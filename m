From: "mmcelikok" <mmcelikok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyTorch 1 Dependencies Couldn't Be Built
Date: Wed, 22 Nov 2017 10:29:03 +0000
Message-ID: <31930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31930
X-GitHub-Login: mmcelikok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
nix-env -iA doesn't work for Pytorch. 
@ericsagnes 
@teh 

### Steps to reproduce
The config.nix at ~/.config/nixpkgs/ 
{ pkgs }:

with pkgs;
{
allowUnfree = true;
packageOverrides = pkgs: rec {
  pythonProto = pkgs.python3.withPackages (ps: [
    ps.ipdb
    ps.ipython
    ps.jupyter
    ps.notebook
    ps.numpy
    ps.pandas
    ps.scikitlearn
    ps.scipy
    ps.seaborn
    ps.pytest
    ps.flake8
    ps.tox
    ps.pip
    ps.pytorch
  ]);
 };
}


nix-env -iA nixpkgs.pythonProto

installing ‘python3-3.6.3-env’
these derivations will be built:
  /nix/store/v2cp2qgs8psgx1z68839gpisfp2y15md-source.drv
  /nix/store/wkcyr8r5x3p22wjq7z633a7yrs7b9yc3-python3.6-pytorch-0.2.0.drv
  /nix/store/36xyk9yazx1p5cip8v4zrn8dlhlhy1xb-python3-3.6.3-env.drv
these paths will be fetched (40.74 MiB download, 172.30 MiB unpacked):
  /nix/store/5vdqcnlnr2v8vw2pf6fb2ms1ngx6pcv0-qtwebengine-5.9.1-dev
  /nix/store/cambldxld221p2l6pwny6rwgyfc9yfm7-python3.6-PyQt-5.9
  /nix/store/kyvmdgzs1szgkg548jwc2idwb2n9r2yx-python3.6-qtconsole-4.3.1
  /nix/store/ncvdni5n51aq2c753b4rqhsfxdmazbdz-qtwebengine-5.9.1
  /nix/store/pp0zlih93b2kr190491fpvghjla44a8i-qtwebengine-5.9.1-bin
  /nix/store/px024l7fkjmx4gmmrpgib03y4df4ggn9-python3.6-jupyter-1.0.0
fetching path ‘/nix/store/ncvdni5n51aq2c753b4rqhsfxdmazbdz-qtwebengine-5.9.1’...

*** Downloading ‘https://cache.nixos.org/nar/1qzgxvymbf7miwjx37h309p638mjkvzrb31xm2vvqaamiv6k90va.nar.xz’ to ‘/nix/store/ncvdni5n51aq2c753b4rqhsfxdmazbdz-qtwebengine-5.9.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 36.3M  100 36.3M    0     0  18.1M      0  0:00:02  0:00:02 --:--:-- 14.0M

building path(s) ‘/nix/store/2h16d8kw56hvdn5cr5r6lrjkcf0ha3x5-source’

trying https://github.com/pytorch/pytorch/archive/v0.2.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   123    0   123    0     0    123      0 --:--:-- --:--:-- --:--:--   227
100 1621k  100 1621k    0     0  1621k      0  0:00:01  0:00:01 --:--:-- 1661k
unpacking source archive /tmp/nix-build-source.drv-0/v0.2.0.tar.gz
output path ‘/nix/store/2h16d8kw56hvdn5cr5r6lrjkcf0ha3x5-source’ has r:sha256 hash ‘1s3f46ga1f4lfrcj3lpvvhgkdr1pi8i2hjd9xj9qiz3a9vh2sj4n’ when ‘112mp3r70d8f15dhxm6k7912b5i6c2q8hv9462s808y84grr2jdm’ was expected
fetching path ‘/nix/store/pp0zlih93b2kr190491fpvghjla44a8i-qtwebengine-5.9.1-bin’...
cannot build derivation ‘/nix/store/wkcyr8r5x3p22wjq7z633a7yrs7b9yc3-python3.6-pytorch-0.2.0.drv’: 1 dependencies couldn't be built
killing process 8383
cannot build derivation ‘/nix/store/36xyk9yazx1p5cip8v4zrn8dlhlhy1xb-python3-3.6.3-env.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/36xyk9yazx1p5cip8v4zrn8dlhlhy1xb-python3-3.6.3-env.drv’ failed




## Technical details
these paths will be fetched (0.51 MiB download, 2.48 MiB unpacked):
  /nix/store/560fgblhwx3s3526652par1q1581garx-bash-4.4-p12-doc
  /nix/store/8wyqmzldqp8wiiym2dwd4rl6cpifainn-bash-4.4-p12-info
  /nix/store/946754z307c3lcfyr71ywgq2yywz0fhl-nix-info
  /nix/store/cwn11z4g23qimzds01ms9gzqh18q7j95-bash-4.4-p12-dev
  /nix/store/y0gvcpqpmwhgsays7zlxbafz531f7wla-bash-4.4-p12-man
fetching path ‘/nix/store/560fgblhwx3s3526652par1q1581garx-bash-4.4-p12-doc’...

*** Downloading ‘https://cache.nixos.org/nar/07n6wnnsa7c2vv42qbvgjc7brnwnsypgyc9lssvzl714cwn6nr1w.nar.xz’ to ‘/nix/store/560fgblhwx3s3526652par1q1581garx-bash-4.4-p12-doc’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  271k  100  271k    0     0   271k      0  0:00:01 --:--:--  0:00:01 3932k

fetching path ‘/nix/store/cwn11z4g23qimzds01ms9gzqh18q7j95-bash-4.4-p12-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1c7dwmi30rzb0qn5vhgw1dzn4r57a73n5f651lhlfjbvdm6i0b66.nar.xz’ to ‘/nix/store/cwn11z4g23qimzds01ms9gzqh18q7j95-bash-4.4-p12-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 54304  100 54304    0     0  54304      0  0:00:01 --:--:--  0:00:01  982k

fetching path ‘/nix/store/8wyqmzldqp8wiiym2dwd4rl6cpifainn-bash-4.4-p12-info’...

*** Downloading ‘https://cache.nixos.org/nar/04dzl4jlhxhisiby9lyw2k6q2w5ns3xy1h6gfdc14qn649lshy2f.nar.xz’ to ‘/nix/store/8wyqmzldqp8wiiym2dwd4rl6cpifainn-bash-4.4-p12-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  107k  100  107k    0     0   107k      0  0:00:01 --:--:--  0:00:01 1519k

fetching path ‘/nix/store/y0gvcpqpmwhgsays7zlxbafz531f7wla-bash-4.4-p12-man’...

*** Downloading ‘https://cache.nixos.org/nar/08di0250slfpvsfhm47fy4k6c5a745l0i4ywwjxkikbbq6j8yv9z.nar.xz’ to ‘/nix/store/y0gvcpqpmwhgsays7zlxbafz531f7wla-bash-4.4-p12-man’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 88800  100 88800    0     0  88800      0  0:00:01 --:--:--  0:00:01 1636k

fetching path ‘/nix/store/946754z307c3lcfyr71ywgq2yywz0fhl-nix-info’...

*** Downloading ‘https://cache.nixos.org/nar/05gyfswdjymk609vxjbxn332avr80n0i6c8alfrpji1yb88ilf8d.nar.xz’ to ‘/nix/store/946754z307c3lcfyr71ywgq2yywz0fhl-nix-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1640  100  1640    0     0   1640      0  0:00:01 --:--:--  0:00:01 36444

 - system: `"x86_64-linux"`
 - host os: `Linux 4.10.0-38-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(celikom1): `"nixpkgs-18.03pre120540.b8f7027360"`
 - nixpkgs: `/u/30/celikom1/unix/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31930
