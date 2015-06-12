From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?attribute_=E2=80=98gtk3=5F16=E2=80=99_missing,_at_"/etc/nixos/c?= =?utf-8?q?onfiguration.nix"?=
Date: Fri, 12 Jun 2015 15:48:41 +0000
Message-ID: <8311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8311
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure where to start looking...
Didn't change anything since last build, now seeing this when trying to rebuild or install anything new.

``` sh
nixos-version 
15.06pre62649.f93a8ee (Dingo)
```

Relevan't configuration section:

``` nix
...
environment = {
    systemPackages = with pkgs; [
      ack
      aspellDicts.en
      aspellDicts.es
      aspellDicts.fr
      aspellDicts.nl
      bashCompletion
      coreutils
      emacs
      firefoxWrapper
      gnome3
      gnome3.dconf
      gnupg
      htop
      mbpfan
      tmux
      vim
      wget
      zsh
    ];
    gnome3.packageSet = pkgs.gnome3_16;
    #resumeCommands = "systemctl restart nscd";
  };

...

 nixpkgs = {
    config = {
      allowUnfree = true;
      chromium.enablePepperFlash = true;
      chromium.enablePepperPDF = true;
      firefox.enableGoogleTalkPlugin = true;
      firefox.enableAdobeFlash = true;
      packageOverrides = pkgs: {
    gtk3 = pkgs.gtk3_16;
    gnome3 = pkgs.gnome3_16; 
        emacs = pkgs.emacs.override { gtk = pkgs.gtk3; };
      };
    };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8311
