From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kmail: init at 17.04.0
Date: Fri, 12 May 2017 20:55:04 +0000
Message-ID: <20576.c301183726@nixpkgs.nixlore.dev>
In-Reply-To: <20576@nixpkgs.nixlore.dev>
References: <20576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20576#issuecomment-301183726
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `nixos-unstable` konsole also does not show icons when not running under plasma. Even with `XDG_CURRENT_DESKTOP=KDE`.

Excerpt from `configuration.nix`:
```
  # Enable the KDE Desktop Environment.
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.lumina.enable = true;
#  services.xserver.displayManager.sddm.enable = true;
#  services.xserver.desktopManager.plasma5.enable = true;
```

```bash
$ nix-env -q
breeze-icons-5.33.0
firefox-52.0.1esr
git-2.12.2
kmail-17.04.0
konsole-17.04.0
oxygen-icons5-5.33.0
pstree-2.39
```

When I install plasma from nixos-unstable, konsole and kmail have icons. They also have the same Qt version.

Account assistant shows triple and double entries.

![account_assistant](https://cloud.githubusercontent.com/assets/608417/26016551/d04bdc90-3765-11e7-8263-0fe2dd9b42dc.png)

Nice that it works on unstable. I'm not willing to make that my daily work environment though.
