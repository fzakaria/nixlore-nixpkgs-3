From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaged versions of Python modules hypothesis and typing are incompatible
Date: Tue, 03 Dec 2019 13:47:21 +0000
Message-ID: <70431.c561174940@nixpkgs.nixlore.dev>
In-Reply-To: <70431@nixpkgs.nixlore.dev>
References: <70431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70431#issuecomment-561174940
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue on master.

```
[davidak@ethmoid:~/code/nixpkgs]$ nix-shell -I nixpkgs=/home/davidak/code/nixpkgs -p 'python.withPackages (ps: [ ps.hypothesis ps.typing ps.enum34 ])' --run 'python -c "import hypothesis"'
these derivations will be built:
  /nix/store/623xqggi7bcbkr5zh70gwhaq8a8gcpvf-python-2.7.17-env.drv
these paths will be fetched (0.74 MiB download, 4.42 MiB unpacked):
  /nix/store/7lmp0d0jl5iyg38pma64jy1d8azb4gr2-python2.7-attrs-19.3.0
  /nix/store/7lxlx7gpc3caxhw0qsvnhcr39fg10mdh-python2.7-coverage-4.5.4
  /nix/store/kmzigdidq84lhrkwgm435m62x72xqvxh-bash-interactive-4.4-p23-dev
  /nix/store/ni0v98pj8j0nxqk6s1yfddmm4m4pg2lv-python2.7-typing-3.7.4.1
  /nix/store/nk08da19w53ak5ymn0avcnd0szb3a332-python2.7-enum34-1.1.6
  /nix/store/z00r5g10hpw3ykqd3ng4rz9dzrf1hga9-python2.7-hypothesis-4.41.0
copying path '/nix/store/kmzigdidq84lhrkwgm435m62x72xqvxh-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7lxlx7gpc3caxhw0qsvnhcr39fg10mdh-python2.7-coverage-4.5.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nk08da19w53ak5ymn0avcnd0szb3a332-python2.7-enum34-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/7lmp0d0jl5iyg38pma64jy1d8azb4gr2-python2.7-attrs-19.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ni0v98pj8j0nxqk6s1yfddmm4m4pg2lv-python2.7-typing-3.7.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/z00r5g10hpw3ykqd3ng4rz9dzrf1hga9-python2.7-hypothesis-4.41.0' from 'https://cache.nixos.org'...
building '/nix/store/623xqggi7bcbkr5zh70gwhaq8a8gcpvf-python-2.7.17-env.drv'...
created 687 symlinks in user environment
```

Keep in mind that python 2.7 will be deprecated in 28 days! https://pythonclock.org/

Also no issue with python 3.

`nix-shell -I nixpkgs=/home/davidak/code/nixpkgs -p 'python3.withPackages (ps: [ ps.hypothesis ps.typing ps.enum34 ])' --run 'python -c "import hypothesis"'`
