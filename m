From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: suppress additional harmless warnings
Date: Tue, 14 Nov 2017 09:03:50 +0000
Message-ID: <31646.c344190163@nixpkgs.nixlore.dev>
In-Reply-To: <31646@nixpkgs.nixlore.dev>
References: <31646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31646#issuecomment-344190163
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. To test NixOS modules changes I generally do this:

1. write a configuration sample to test.nix, in this case something like:
```
 { config, pkgs, ...}:

{
  networking.hostName = "vmhost";
  users.extraUsers.vm = {
    isNormalUser = true;
    password     = "vm";
    shell        = "${pkgs.fish}/bin/fish";
    extraGroups  = [ "wheel" ];
  };
  programs.fish.enable = true;
}
```

2. Use `nixos-rebuild -I nixpkgs=$HOME/src/nixpkgs -I nixos-config=$HOME/src/test.nix build-vm`
to build a virtual machine with the above configuration. (use the appropriate paths for nixpkgs and test.nix)

3. Run `./result/bin/run-vmhost-vm` to start the VM and test the changes.

It seems ok, could you just fix the indentation in the patch file?
