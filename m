From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 16 Oct 2020 23:00:27 +0000
Message-ID: <80272.rc506755560@nixpkgs.nixlore.dev>
In-Reply-To: <80272.rc502252562@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.rc502252562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r506755560
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -625,6 +625,7 @@ self: super:
>        if (!isDarwin)
>        then {
>          outputs = [ "out" "dev" ];
> +        patches = [ ./dont-create-logdir.patch ];

The xorgserver patches don't actually change the defaults (or any behaviour in NixOS for that matter). They are patches which make workarounds we had to add in NixOS obsolete.
