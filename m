From: "cjxgm" <cjxgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd.nspawn: fix missing suffix
Date: Wed, 05 Jul 2017 10:49:41 +0000
Message-ID: <27117.c313069161@nixpkgs.nixlore.dev>
In-Reply-To: <27117@nixpkgs.nixlore.dev>
References: <27117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27117#issuecomment-313069161
X-GitHub-Login: cjxgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this on my machine:
```
root@nixarch /e/nixos# cd /etc/systemd/nspawn/
root@nixarch /n/s/b23dmksgmpcnxik1fs3lkxgsaxvgzmw8-nspawn-units# la
total 172K
dr-xr-xr-x   2 root root   4.0K Jan  1  1970 ./
drwxrwxr-t 407 root nixbld 164K Jul  5 18:48 ../
lrwxrwxrwx   1 root root     58 Jan  1  1970 arch -> /nix/store/hqd0b2jvv5s1s4w4162kjn2ny63fnpz1-unit-arch/arch
```

And with my patch applied:
```
root@nixarch ~/nixpkgs# nixos-rebuild switch -I nixpkgs=/root/nixpkgs
...
root@nixarch ~/nixpkgs# la /etc/systemd/nspawn/
total 176K
dr-xr-xr-x   2 root root   4.0K Jan  1  1970 ./
drwxrwxr-t 407 root nixbld 164K Jul  5 18:48 ../
lrwxrwxrwx   1 root root     72 Jan  1  1970 arch.nspawn -> /nix/store/387qy53vvz33db6h3r42q69k736fyy7q-unit-arch.nspawn/arch.nspawn
```

My configuration is:
```nix
{
  # ...
  systemd.nspawn.arch = {
    execConfig = {
      PrivateUsers = "no";
    };
  };
  # ...
}
```
