From: "HeapUnderfl0w" <HeapUnderfl0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ripcord: init at 0.4.18
Date: Sun, 13 Oct 2019 03:10:31 +0000
Message-ID: <71066.rc334260949@nixpkgs.nixlore.dev>
In-Reply-To: <71066.rc334260383@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev> <71066.rc334260383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066#discussion_r334260949
X-GitHub-Login: HeapUnderfl0w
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

afaik ripcord never attempts to self update. Ripcord only queries the update URL to show update notifications in Ripcord itself (which the `RIPCORD_ALLOW_UPDATES` disables).
