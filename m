From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbeefPlugins.opus: init at 0.8
Date: Fri, 23 Feb 2018 23:45:26 +0000
Message-ID: <35428.rc170395400@nixpkgs.nixlore.dev>
In-Reply-To: <35428.patch.2cb88c524b9f@nixpkgs.nixlore.dev>
References: <35428@nixpkgs.nixlore.dev> <35428.patch.2cb88c524b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35428#discussion_r170395400
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14864,7 +14864,12 @@ with pkgs;
> [...]
>  
> -  deadbeef-mpris2-plugin = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
> +  deadbeefPlugins = {
> +    mpris2 = callPackage ../applications/audio/deadbeef/plugins/mpris2.nix { };
> +    opus = callPackage ../applications/audio/deadbeef/plugins/opus.nix { };
> +  };
> +
> +  deadbeef-mpris2-plugin = deadbeefPlugins.mpris2; # renamed on 2018-02-23

Maybe `pkgs/top-level/aliases.nix` instead? Or do we want this permanent?
