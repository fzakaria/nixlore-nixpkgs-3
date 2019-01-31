From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] singularity: 2.6.0 -> 3.0.1
Date: Thu, 31 Jan 2019 11:02:12 +0000
Message-ID: <50939.c459304090@nixpkgs.nixlore.dev>
In-Reply-To: <50939@nixpkgs.nixlore.dev>
References: <50939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50939#issuecomment-459304090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just the following `vm.nix` in [nixos-shell](https://github.com/Mic92/nixos-shell):

```
{ pkgs, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  services.openssh.enable = true;
  programs.singularity.enable = true;
}
```

but got the following error:


```
mv: cannot stat '/nix/store/wh092jwszihcsn9q8ysjri0ww3gxic70-singularity-3.0.1/libexec/singularity/bin/starter-suid': No such file or directory
builder for '/nix/store/aj5hjc0yzys9r3h7y03q1py4lfqgbiwi-singularity-3.0.1.drv' failed with exit code 1
error: build of '/nix/store/aj5hjc0yzys9r3h7y03q1py4lfqgbiwi-singularity-3.0.1.drv' on 'ssh://nix@eve.thalheim.io' failed: builder for '/nix/store/aj5hjc0yzys9r3h7y03q1py4lfqgbiwi-singularity
-3.0.1.drv' failed with exit code 1
```
