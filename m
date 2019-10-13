From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: don't conflict with plymouth-quit
Date: Sun, 13 Oct 2019 06:46:46 +0000
Message-ID: <71065.rc334265165@nixpkgs.nixlore.dev>
In-Reply-To: <71065.rc334265123@nixpkgs.nixlore.dev>
References: <71065@nixpkgs.nixlore.dev> <71065.rc334265123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71065#discussion_r334265165
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -171,7 +171,6 @@ in
>      ];
>      systemd.services.display-manager.conflicts = [
>        "getty@tty${gdm.initialVT}.service"

Probably worth a comment since this is used by upstream.
