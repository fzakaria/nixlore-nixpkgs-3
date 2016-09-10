From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cua-mode source URL is dead
Date: Sat, 10 Sep 2016 09:28:40 +0000
Message-ID: <18338.c246101971@nixpkgs.nixlore.dev>
In-Reply-To: <18338@nixpkgs.nixlore.dev>
References: <18338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18338#issuecomment-246101971
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://tarballs.nixos.org is [a hashed mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix#L4-L6) and uses a [different algorithm for finding actual url](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L65).

Downloading source succeeds:

```
rasen@Larry ~/nixpkgs> nix-build -A emacsPackages.cua.src --check
checking path(s) ‘/nix/store/5jw4prhh04di7gaaqq8jip0jj8cdv5ja-cua-mode-2.10.el’

trying http://tarballs.nixos.org/md5/5bf5e43f5f38c8383868c7c6c5baca09
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  100k  100  100k    0     0   130k      0 --:--:-- --:--:-- --:--:--  556k
/nix/store/5jw4prhh04di7gaaqq8jip0jj8cdv5ja-cua-mode-2.10.el
```
