From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Sat, 17 Feb 2018 12:18:54 +0000
Message-ID: <34194.rc168920594@nixpkgs.nixlore.dev>
In-Reply-To: <34194.patch.ea6f8c3458fe@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev> <34194.patch.ea6f8c3458fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#discussion_r168920594
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
> @@ -48,9 +48,10 @@ in
>        after = [ "display-manager.service" ];
>        conflicts = [ "getty@tty7.service" ];
>        path = [ pkgs.kmod ];
> +      wantedBy = [ "multi-user.target" ];

My memory is hazy but I think this service is started automatically by udev rules, so no need for that.
