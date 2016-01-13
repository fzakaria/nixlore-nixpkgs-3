From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SourceCode Pro with incorrect SHA256
Date: Wed, 13 Jan 2016 22:57:15 +0000
Message-ID: <12372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12372
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure why the hash would have changed in Adobe's archive...

```
zsh/3 474 [255] # nix-channel --list  
nixos https://nixos.org/channels/nixos-15.09
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

```
zsh/3 476 [130] # nix-channel --update
downloading Nix expressions from ‘https://nixos.org/releases/nixos/15.09/nixos-15.09.911.53286a8//nixexprs.tar.xz’...
downloading ‘https://nixos.org/releases/nixos/15.09/nixos-15.09.911.53286a8//nixexprs.tar.xz’... [6400/6760 KiB, 335.7 KiB/s]
downloading Nix expressions from ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.03pre74770.2b7b3aa//nixexprs.tar.xz’...
downloading ‘https://nixos.org/releases/nixpkgs/nixpkgs-16.03pre74770.2b7b3aa//nixexprs.tar.xz’... [5056/6678 KiB, 1140.2 KiB/s]
unpacking channels...
```

```
trying https://github.com/adobe-fonts/source-code-pro/archive/2.010R-ro/1.030R-it.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   148    0   148    0     0    796      0 --:--:-- --:--:-- --:--:--   875
100 7502k  100 7502k    0     0  3416k      0  0:00:02  0:00:02 --:--:-- 5919k
output path ‘/nix/store/zajz82ssvqvjkkw526rq2vq4z82rkkbq-1.030R-it.tar.gz’ has sha256 hash ‘1y44p2i7hd1klq81xbh796y7n4rzjvn37jrqw0nz31k59v8a1r9y’ when ‘12wijgxrdzqxpw2q420nsq9aj454vhg3rq6n81jbqvgzxhxjpf7w’ was expected
building path(s) ‘/nix/store/dcz57s155y1hpkfjinmkl2dnnp0hrvfm-Xresources-Xft’
cannot build derivation ‘/nix/store/j0cv6jhxjij0sk3s56pbscy1b0mgsjp9-source-code-pro-2.010.drv’: 1 dependencies couldn't be built
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12372
