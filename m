From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: don't conflict with plymouth-quit
Date: Sun, 13 Oct 2019 06:45:37 +0000
Message-ID: <71065.rc334265123@nixpkgs.nixlore.dev>
In-Reply-To: <71065.patch.ed20a541c59f@nixpkgs.nixlore.dev>
References: <71065@nixpkgs.nixlore.dev> <71065.patch.ed20a541c59f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71065#discussion_r334265123
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -171,7 +171,6 @@ in
>      ];
>      systemd.services.display-manager.conflicts = [
>        "getty@tty${gdm.initialVT}.service"

```suggestion
       "getty@tty${gdm.initialVT}.service"
       # TODO: Add "plymouth-quit.service" so GDM can control when plymouth quits.
       # Currently this breaks switching configurations while using plymouth.
```
