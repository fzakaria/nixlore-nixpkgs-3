From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak-client: fix stuck build
Date: Wed, 25 Sep 2019 21:03:47 +0000
Message-ID: <69431.c535220336@nixpkgs.nixlore.dev>
In-Reply-To: <69431@nixpkgs.nixlore.dev>
References: <69431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69431#issuecomment-535220336
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`HEAD~1` gets stuck for me as reported in #69415 with the following ps-tree

```shell
nix-daemon --daemon
 \_ nix-daemon 31711
     \_ bash -e /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
         \_ sh -xe /nix/store/wkia500ys2xqb0rih7n4vnhnfy1px2h4-TeamSpeak3-Client-linux_amd64-3.3.0.run
             \_ sh -xe /nix/store/wkia500ys2xqb0rih7n4vnhnfy1px2h4-TeamSpeak3-Client-linux_amd64-3.3.0.run
             \_ less
```

I'm currently running:

```shell
# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.13, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-20.03pre193829.f0fec244ca3"`
 - channels(fabian): `"nixos-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
