From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/none: remove
Date: Thu, 02 Apr 2020 06:05:53 +0000
Message-ID: <84037.c607640161@nixpkgs.nixlore.dev>
In-Reply-To: <84037@nixpkgs.nixlore.dev>
References: <84037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84037#issuecomment-607640161
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change causes an error:

```
building the system configuration...
trace: Default graphical session, 'xmonad', not found.
Valid names for 'services.xserver.displayManager.defaultSession' are:
  

trace: Default graphical session, 'xmonad', not found.
Valid names for 'services.xserver.displayManager.defaultSession' are:
  

error: The option value `services.xserver.displayManager.defaultSession' in `/etc/nixos/configuration.nix' is not of type `session name'.
(use '--show-trace' to show detailed location information)
```

I've tried using both "none+xmonad" and "xmonad" as the `defaultSession`:

```
  services.xserver = {
     enable = true;
     windowManager.xmonad = {
       enable = true;   
     };

    displayManager.defaultSession = "xmonad";
    displayManager.lightdm = {
	enable = true;
     };
  };
```
