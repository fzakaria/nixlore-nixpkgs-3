From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 19 Mar 2019 20:27:05 +0000
Message-ID: <56265.rc267082254@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc267018798@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc267018798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r267082254
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mopidy.nix b/nixos/modules/services/audio/mopidy.nix
> @@ -99,6 +95,7 @@ in {
>        extraGroups = [ "audio" ];
>        description = "Mopidy daemon user";
>        home = "${cfg.dataDir}";
> +      createHome = true;

Great point.
