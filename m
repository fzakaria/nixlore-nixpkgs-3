From: "vSLG" <vSLG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.configurationName unused?
Date: Fri, 02 Feb 2024 11:40:45 +0000
Message-ID: <15416.c1923639395@nixpkgs.nixlore.dev>
In-Reply-To: <15416@nixpkgs.nixlore.dev>
References: <15416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15416#issuecomment-1923639395
X-GitHub-Login: vSLG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I work around this with the following snippet, edit according to your needs
```nix
system.activationScripts.update-grub-menu = {
  text = ''
    echo "Updating GRUB menu entry name..."

    GRUB_CFG="/boot/grub/grub.cfg"
    BACKUP_GRUB_CFG="/boot/grub/grub.cfg.bak"
    SEARCH_STR="\"NixOS"
    REPLACE_STR="\"<whatever text you want>"

    if [ -f "$GRUB_CFG" ]; then
        cp "$GRUB_CFG" "$BACKUP_GRUB_CFG"
        ${pkgs.gnused}/bin/sed -i "s/$SEARCH_STR/$REPLACE_STR/g" "$GRUB_CFG"
    else
        echo "Error: GRUB configuration file not found."
    fi
  '';
};
```
