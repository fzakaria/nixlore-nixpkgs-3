From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for db generation to the dconf module
Date: Mon, 01 Jan 2018 15:43:38 +0000
Message-ID: <33275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33275
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the dconf module allows creating profiles.
Additionally, if we want to set relocatable gsettings schemas, we cannot override them with 
`services.xserver.desktopManager.gnome3.extraGSettingsOverrides`. An option is to add dbs to dconf. This blog post explains the problem & solution: https://blog.chapus.net/more-gnome-unity-system-defaults/.

That's why I think dbs support in the dconf module would be useful.

I tried hacking the module (in `dconf.nix`), trying to imitate what has been done in `environment.etc`, but I failed at it: I'm not confident enough with the nix language. So I have no patch to suggest, sorry.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33275
