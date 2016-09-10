From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: batik source URL is dead
Date: Sat, 10 Sep 2016 09:25:06 +0000
Message-ID: <18339.c246101802@nixpkgs.nixlore.dev>
In-Reply-To: <18339@nixpkgs.nixlore.dev>
References: <18339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18339#issuecomment-246101802
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

http://tarballs.nixos.org is [a hashed mirror](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/mirrors.nix#L4-L6) and uses a [different algorithm for finding actual url](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh#L65).

Downloading source suceeds:

```
rasen@Larry ~/nixpkgs> nix-build -A batik.src --check
checking path(s) ‘/nix/store/d38wqq4v7q6vb76mbf5dg8kssk2gi0g4-batik-1.6.zip’

trying http://tarballs.nixos.org/md5/edff288fc64f968ff96ca49763d50f3c
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 7590k  100 7590k    0     0   617k      0  0:00:12  0:00:12 --:--:--  613k
/nix/store/d38wqq4v7q6vb76mbf5dg8kssk2gi0g4-batik-1.6.zip
```
