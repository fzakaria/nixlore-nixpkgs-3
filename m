From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cbatticon has no icon
Date: Sat, 07 Jan 2017 11:36:35 +0000
Message-ID: <21731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21731
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In my awesomewm tray, the cbatticon is visible, but uses the default "no icon available" icon.

I set my .config/gtk-3.0/settings.ini up with
[Settings]
gtk-fallback-icon-theme = Adwaita
gtk-icon-theme-name = Paper

But this had no effect, except to use the "no icon available" icon from Paper 

### Steps to reproduce

Cbatticon is in my configuration.nix and is autostarted on login:
	services.xserver = {
		enable = true;
		windowManager.awesome.enable = true;
		windowManager.default = "awesome";
		displayManager = {
			slim.defaultUser = "bobbles";
			sessionCommands = ''
				${pkgs.networkmanagerapplet}/bin/nm-applet &
				${pkgs.cbatticon}/bin/cbatticon &
				'';
		};

environment.systemPackages = with pkgs; [

#...

cbatticon

#...
];

## Technical details

* System: 17.03pre98008.59dbcef (Gorilla)
* Nix version: 111.4
* Nixpkgs version: 17.03pre98383.7ee897a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21731
