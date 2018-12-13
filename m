From: "timbess" <timbess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 18.09: Stable nvidia drivers not compatible with RTX 2070
Date: Thu, 13 Dec 2018 06:42:50 +0000
Message-ID: <51768.c446859746@nixpkgs.nixlore.dev>
In-Reply-To: <51768@nixpkgs.nixlore.dev>
References: <51768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51768#issuecomment-446859746
X-GitHub-Login: timbess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it works now. I had set the unfree setting incorrectly in one of the configs. For anyone else who runs into this, I did:

1. ```sudo nix-channel --add https://nixos.org/channels/nixos-unstable unstable```
2. ```sudo nix-channel --update```
3. Reboot
4. modify configuration to add unstable and override nvidia stable driver:
```
baseconfig = { allowUnfree = true; };
unstable = import <unstable> { config = baseconfig; };
```
```
  nixpkgs.config = baseconfig // {
      packageOverrides = super: let self = super.pkgs; in
      {
        linuxPackages = super.linuxPackages_latest.extend (self: super: {
          nvidiaPackages = super.nvidiaPackages // {
            stable = unstable.linuxPackages_latest.nvidiaPackages.stable_410;
          };
        });
      };
  };
5. ```sudo nixos-rebuild switch --upgrade```
```
