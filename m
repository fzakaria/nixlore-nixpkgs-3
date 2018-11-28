From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chmod cannot operate on dangling symlink
Date: Wed, 28 Nov 2018 21:36:06 +0000
Message-ID: <51025.c442613486@nixpkgs.nixlore.dev>
In-Reply-To: <51025@nixpkgs.nixlore.dev>
References: <51025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51025#issuecomment-442613486
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied `virtualbox-demo.nix` and other imported .nix under my /etc/nixos and commented the `import ../installer/cd-dvd/channel.nix` 
--> rebuilds successfully

Uncommenting it and replacing the chmod with `chmod -R u+w $out/nixos || true` 
--> rebuild failing again with the error message `cannot operate on dangling symlink`

But that chmod has been here for years so it's not the source of this recent issue.

The ownership of the problematic file is probably not right (should be `root:root`):
```shell
$ ll /nix/store/8zrybbng442ddvwkyi8s8s2lr4amj7ml-nixos-19.03pre159472.80738ed9dc0/nixos
lrwxrwxrwx 1 nixbld1 nixbld 82 Jan  1  1970 /nix/store/8zrybbng442ddvwkyi8s8s2lr4amj7ml-nixos-19.03pre159472.80738ed9dc0/nixos -> /nix/store/zkqn8mj44lp5ii8ck2jxp137y9w6d1g1-nixos-19.03pre159472.80738ed9dc0/nixos
```
