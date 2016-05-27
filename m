From: "proteansec" <proteansec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seahorse: couldn't add keyring - no such secret collection at path: /
Date: Fri, 27 May 2016 09:58:56 +0000
Message-ID: <14966.c222108274@nixpkgs.nixlore.dev>
In-Reply-To: <14966@nixpkgs.nixlore.dev>
References: <14966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14966#issuecomment-222108274
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just today I've restarted a computer due to the system freezing - not sure what happened though. But after a restart, everything suddenly started to work. Now I'm able to create a new keyring in seahorse without any problems. My configuration.nix is the following:

```
  environment.systemPackages = with pkgs; [
    gnome3.gnome_keyring
    python27Packages.keyring
  }

  services = {
    gnome3 = {
      gnome-keyring.enable = true;
      seahorse.enable = true;
      at-spi2-core.enable = true;
    };
  };
```

Also, remember to restart the computer in order for changes to take effect. Alternatively, you can investigate the exact service that needs to be restarted and do so manually, or the change needs to be incorporated into the nix when applying the new configuration with **nixos-rebuild**.

Can somebody test the changes to confirm whether this solves the problem or not.
