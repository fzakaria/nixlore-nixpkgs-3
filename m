From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ripcord: init at 0.4.18
Date: Sun, 13 Oct 2019 03:54:13 +0000
Message-ID: <71066.rc334261651@nixpkgs.nixlore.dev>
In-Reply-To: <71066.rc334260383@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev> <71066.rc334260383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066#discussion_r334261651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;
> +  };
> +in appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''

I personally would not like update notifications for software delivered via package manger. You end up in annoying situations where there's a new version released but it's not packaged yet so you get notified over and over.
