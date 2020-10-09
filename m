From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Startx: Implement xserverArgs, improve logfile location
Date: Fri, 09 Oct 2020 07:56:22 +0000
Message-ID: <80272.rc502252562@nixpkgs.nixlore.dev>
In-Reply-To: <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
References: <80272@nixpkgs.nixlore.dev> <80272.patch.c05f8c1a278e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80272#discussion_r502252562
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -625,6 +625,7 @@ self: super:
>        if (!isDarwin)
>        then {
>          outputs = [ "out" "dev" ];
> +        patches = [ ./dont-create-logdir.patch ];

What confuses me is that this change, and where all the defaults are changed are set in different commits (the last one, and the commit after this one). If you could squash them all into once, and connect everything in the commit message, it'd be great.
