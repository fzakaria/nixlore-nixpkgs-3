From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPG_AGENT_INFO and SSH_AUTH_SOCK are not set globally with gnome 3.16 keyring
Date: Mon, 18 May 2015 16:54:11 +0000
Message-ID: <7891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7891
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently switched to gnome 3.16 under nixos. To do that, I changed my `configuration.nix`:

``` nix
{
  services.xserver.desktopManager.gnome3.sessionPath = with pkgs.gnome3_16; [ gpaste ];
  environment.gnome3.packageSet = pkgs.gnome3_16;
  nixpkgs.config.packageOverrides = pkgs: {
    gtk3 = pkgs.gtk3_16;
    gnome3 = pkgs.gnome3_16;
  };
}
```

Unfortunately, the gnome terminal does have neither the `GPG_AGENT_INFO` nor the `SSH_AUTH_SOCK` environment variables set anymore. As soon as I set them manually with

``` bash
export GPG_AGENT_INFO=/run/user/1000/keyring/gpg:0:1
export SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
```

things work fine.

It was working fine with Gnome 3.12.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7891
