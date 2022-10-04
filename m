From: "adamoudad" <adamoudad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox "Kernel driver not accessible"
Date: Tue, 04 Oct 2022 19:19:20 +0000
Message-ID: <76108.c1267472888@nixpkgs.nixlore.dev>
In-Reply-To: <76108@nixpkgs.nixlore.dev>
References: <76108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76108#issuecomment-1267472888
X-GitHub-Login: adamoudad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I am interested to know the virtualbox version you have installed. Mine is `6.1.34`.
I have the following lines in my `/etc/nixos/configuration.nix`
```
  virtualisation.virtualbox.host.enable = true;
  users.extraGroups.vboxusers.members = [ "adam" ];
```
and vboxusers does appear when I run  `groups`, but I still have the error message "Kernel driver not accessible" when running VirtualBox as the user `adam`. If I run `sudo VirtualBox`, everything works fine, so I believe this is a problem of access rights, but what is wrong with my configuration then?
