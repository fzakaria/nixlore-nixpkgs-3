From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 08 Nov 2017 17:16:30 +0000
Message-ID: <31150.c342888573@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-342888573
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently buidling `carnix` fails for me:

```console
$ nix-shell -p carnix
trying https://crates.io/api/v1/crates/serde_derive/1.0.19/download
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  9825  100  9825    0     0   9825      0  0:00:01  0:00:01 --:--:-- 20092
unpacking source archive /build/download
do not know how to unpack source archive /build/download
builder for '/nix/store/7rj67il1lkcvp06jyh8ccg17vff9pdpx-carnix-0.4.0.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/gvc2wv9l64rwkwklx0wqgnipc1ncxlpi-rust_carnix-0.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gvc2wv9l64rwkwklx0wqgnipc1ncxlpi-rust_carnix-0.4.0.drv' failed
```
