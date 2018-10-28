From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tmux: fix tmux sha256 hash
Date: Sun, 28 Oct 2018 10:47:00 +0000
Message-ID: <49327.c433694061@nixpkgs.nixlore.dev>
In-Reply-To: <49327@nixpkgs.nixlore.dev>
References: <49327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49327#issuecomment-433694061
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, logs of checking the same fetching derivation, different results within a couple minutes.

```
checking outputs of '/nix/store/4glcwlmsrgwjr4lnjvaz9xmgmqc5ajgc-source.drv'...

trying https://github.com/tmux/tmux/archive/2.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   114    0   114    0     0    223      0 --:--:-- --:--:-- --:--:--   223
100  622k    0  622k    0     0   216k      0 --:--:--  0:00:02 --:--:--  312k
unpacking source archive /build/2.8.tar.gz
/nix/store/ajlv30w3yzqsjsb6rrwrr8v478fgjf30-source
```

vs.

```
checking outputs of '/nix/store/4glcwlmsrgwjr4lnjvaz9xmgmqc5ajgc-source.drv'...

trying https://github.com/tmux/tmux/archive/2.8.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   114    0   114    0     0    205      0 --:--:-- --:--:-- --:--:--   204
100  622k    0  622k    0     0   332k      0 --:--:--  0:00:01 --:--:--  855k
unpacking source archive /build/2.8.tar.gz
fixed-output derivation produced path '/nix/store/5ffizfra8bqflflbi985d6y427ndq8a9-source' with sha256 hash '1fy87wvxn7r7jzqapvjisc1iizic3kxqk2lv83giqmw1y4g3s7rl' instead of the expected hash '0n8sjddy00xgh1rvvw968hh72pyslg1gahmzajfc4b3xax87drpi'
error: build of '/nix/store/4glcwlmsrgwjr4lnjvaz9xmgmqc5ajgc-source.drv' failed
```
