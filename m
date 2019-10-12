From: "bbarker" <bbarker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS system misconfiguration: ldconfig -p has exit status 1
Date: Sat, 12 Oct 2019 02:21:55 +0000
Message-ID: <35387.c541274618@nixpkgs.nixlore.dev>
In-Reply-To: <35387@nixpkgs.nixlore.dev>
References: <35387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35387#issuecomment-541274618
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having the issue on one of my systems. Oddly it occurs when running `stack --nix build`, which i've certainly run on other NixOS systems (albeit maybe slightly different versions).

```
[nix-shell:/opt/purescript-dynlangs]$ ldconfig -p                                                                                                                                                                                                                                                                                                                          │·······························································
ldconfig: Can't open cache file /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/etc/ld.so.cache                                                                                                                                                                                                                                                                     │·······························································
: No such file or directory                                                                                                                                                                                                                                                                                                                                                │·······························································                                                                                                                                                                                                                                                                                                                                                                           │·······························································
[nix-shell:/opt/purescript-dynlangs]$ stack --nix build                                                                                                                                                                                                                                                                                                                    │·······························································
/nix/store/8bh94qdmga1zkb85li56380i44ay82cs-glibc-2.27-bin/bin/ldconfig: Can't open cache file /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/etc/ld.so.cache                                                                                                                                                                                                      │·······························································
: No such file or directory                                                                                                                                                                                                                                                                                                                                                │·······························································I don't know how to install GHC on your system configuration, please install manually
```

My system info:

 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                                                                │·······························································
 - host os: `Linux 4.14.109, NixOS, 18.09.2456.43ba99fa035 (Jellyfish)`                                                                                                                                                                                                                                                                                                    │·······························································
 - multi-user?: `yes`                                                                                                                                                                                                                                                                                                                                                      │·······························································
 - sandbox: `yes`                                                                                                                                                                                                                                                                                                                                                          │·······························································
 - version: `nix-env (Nix) 2.1.3`                                                                                                                                                                                                                                                                                                                                          │·······························································
 - channels(nixos): `""`                                                                                                                                                                                                                                                                                                                                                   │·······························································
 - channels(root): `"nixos-18.09.2456.43ba99fa035"`                                                                                                                                                                                                                                                                                                                        │·······························································
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
