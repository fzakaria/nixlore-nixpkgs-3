From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No validation for environment.gnome3.excludePackages
Date: Mon, 14 Sep 2020 12:31:56 +0000
Message-ID: <24667.c692021534@nixpkgs.nixlore.dev>
In-Reply-To: <24667@nixpkgs.nixlore.dev>
References: <24667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24667#issuecomment-692021534
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this stems from these program modules being enabled by default? 

https://github.com/NixOS/nixpkgs/blob/f9a8f94ee0820e24863b78517ad7af270f746b30/nixos/modules/services/x11/desktop-managers/gnome3.nix#L366-L373

Something like this would work right? Or maybe an assertion would be better suited

```nix
programs.evince.enable = mkDefault !(lib.elem pkgs.gnome3.evince config.environment.gnome3.excludePackages);
...
```
