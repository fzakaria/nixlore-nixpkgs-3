From: "cfouche3005" <cfouche3005@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Wed, 23 Oct 2024 07:56:05 +0000
Message-ID: <69414.c2431203277@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2431203277
X-GitHub-Login: cfouche3005
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on this ? I am trying to use NixOS as lxc container and when I want to build an lxc image using [nixos-generator](https://github.com/nix-community/nixos-generators), I get this error : 
`
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'tarball'
         whose name attribute is located at /nix/store/lbqj1cndic4121whnx8xm0jgb1c8x4xx-source/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'closureInfo' of derivation 'tarball'

         at /nix/store/lbqj1cndic4121whnx8xm0jgb1c8x4xx-source/nixos/lib/make-system-tarball.nix:51:3:

           50|
           51|   closureInfo = closureInfo {
             |   ^
           52|     rootPaths = objects;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - Using host resolv.conf is not supported with systemd-resolved
 `

with this network config : 
```
networking = {
    interfaces.eth0.useDHCP = true;
    useNetworkd = true;
    networkmanager.enable = false;
    firewall.enable = false;
  };
```

I supose my issue is related to this issue
