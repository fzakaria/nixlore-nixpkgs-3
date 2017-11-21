From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tomahawk Segmentation Fault on start
Date: Tue, 21 Nov 2017 07:28:24 +0000
Message-ID: <19238.c345940102@nixpkgs.nixlore.dev>
In-Reply-To: <19238@nixpkgs.nixlore.dev>
References: <19238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19238#issuecomment-345940102
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still occurs with tomahawk-0.8.4, Nix 1.11.15, x86_64-linux, (nixos 17.09).

Interestingly tomahawk is linked to a mix of libboost-1.62.0 and libboost-1.55.0 libraries:

```
$ ldd /nix/store/wjlzyw37f53cpc0bmqds9cvrb5sk1khv-tomahawk-0.8.4/bin/.tomahawk-wrapped  | grep boost
        libboost_filesystem.so.1.62.0 => /nix/store/l9173rmvdcriql6gw6jg9a7r3xwkirk9-boost-1.62.0/lib/libboost_filesystem.so.1.62.0 (0x00007f9c11b65000)
        libboost_system.so.1.62.0 => /nix/store/l9173rmvdcriql6gw6jg9a7r3xwkirk9-boost-1.62.0/lib/libboost_system.so.1.62.0 (0x00007f9c11961000)
        libboost_date_time.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_date_time.so.1.55.0 (0x00007f9c0996f000)
        libboost_filesystem.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_filesystem.so.1.55.0 (0x00007f9c09757000)
        libboost_iostreams.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_iostreams.so.1.55.0 (0x00007f9c0953f000)
        libboost_regex.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_regex.so.1.55.0 (0x00007f9c09244000)
        libboost_system.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_system.so.1.55.0 (0x00007f9c09040000)
        libboost_thread.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_thread.so.1.55.0 (0x00007f9c08e1e000)
        libboost_chrono.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_chrono.so.1.55.0 (0x00007f9c08c17000)
        libboost_atomic.so.1.55.0 => /nix/store/zws0b56ab90g4qwq3wp81hf6a3divb16-boost-1.55.0/lib/libboost_atomic.so.1.55.0 (0x00007f9c08a15000)
```

As suggested by aszlig, adding the following to my `~/.config/nixpkgs/config.nix` fixes the problem for me:

```nix
{
  packageOverrides = pkgs: rec {
    tomahawk = pkgs.tomahawk.override {
      boost = pkgs.boost155;
    };
  };
}
```
