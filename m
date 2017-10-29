From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: remove "getty@tty1.service" conflict definition
Date: Sun, 29 Oct 2017 11:26:31 +0000
Message-ID: <30893.rc147578069@nixpkgs.nixlore.dev>
In-Reply-To: <30893.rc147577433@nixpkgs.nixlore.dev>
References: <30893@nixpkgs.nixlore.dev> <30893.rc147577433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30893#discussion_r147578069
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -125,7 +125,6 @@ in
>        "getty@tty1.service"
>      ];
>  
> -    systemd.services.display-manager.conflicts = [ "getty@tty1.service" ];

After re-reading the systemd behaviour of `Conflicts` IMO what should happen is that tty1 is started, and then replaced by GDM, and if GDM dies (the systemd unit fails) then tty1 should restart. I have a feeling that we're seeing some other interactions here but if removing that line works for people then I'm all for it! (better than a completely broken system, even if we don't necessarily understand why)
