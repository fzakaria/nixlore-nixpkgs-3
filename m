From: "RastislavKish" <RastislavKish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessibility: blind user unable to install nixos
Date: Tue, 30 Apr 2024 16:33:41 +0000
Message-ID: <30760.c2085899885@nixpkgs.nixlore.dev>
In-Reply-To: <30760@nixpkgs.nixlore.dev>
References: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760#issuecomment-2085899885
X-GitHub-Login: RastislavKish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

another blind user here. Has there been any progress on this issue recently?

I recognize NixOS to have great a11y potential, since disabled users can ensure presence of the accessibility services via the config files. But the difficult part is installation itself.

I think this can be split to three separate problems:

* Accessibility of the NixOS minimal TUI
* Accessibility of the NixOS Gnome
* Post-installation accessibility

## NixOS Minimal

This is (AFAIK) a console installation environment, similar to the one of Debian or Arch. Both these systems already have very well implemented screen-reading software. Picking up approach used by one of these seems like the most reasonable choice.

## NixOS Gnome

The installation media comes with preinstalled working Orca, which can be started and used, what is great. Even the graphical installer works without significant problems, so this is a big plus.

What's a bit troublesome at this point is using the terminal, both xterm and gnome-console are inaccessible. That means I'm unable to pull down my Nix script and install the system based on it (at least I'm not aware there would be a graphical way to do this).

one solution is to blindly install gnome-terminal or mate-terminal by typing nix-env --install <package>, but for some reason this makes Orca silent for me and I'm unable to make it speak again. But I do know at least one person using this strategy successfully, so perhaps something's wrong with quickemu on my side.

## Postinstallation accessibility

If a new Nix user installs the system through the graphical installer, the resulting installation should have the a11y tech at least present (if not straight activated, say if Orca was on during the installation).

I see Orca is installed by the Gnome variant, but if I select Mate as my desktop environment during the installation, Orca is not installed. Other desktop managers may have a similar problem, didn't test them so far.

I think there are two approaches here, basically.

* Ensure that all major DE packages of Nix include a working Orca installation, using the rationale that accessibility is equally a part of a DE than say a display server.
* Introduce an accessibility functionality to the installer, that would finetune the default scripts if either usage of AT is detected, or, there could be a switch or a dedicated a11y installation screen similar to the one Ubuntu currently has, I'm not sure how reasonable is it to tweak what Calamares already provides.

These are my observations sofar. Nix already does have the necessary tools to build a decently accessible experience, so there is definitely the ground to build on. I would say the main work that needs to be done is making this process intuitive and convenient, ideally working out of the box so anyone could either boot up the media, install via GUI and get an accessible system if they're new, or, if they already have a configuration file, so they could easily boot the minimal version and apply the configuration tailored to their liking.
