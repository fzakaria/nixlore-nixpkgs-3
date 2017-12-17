From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: lock electron to 1.7.5
Date: Sun, 17 Dec 2017 17:10:03 +0000
Message-ID: <32765.rc157374080@nixpkgs.nixlore.dev>
In-Reply-To: <32765.patch.2a58b1ec908a@nixpkgs.nixlore.dev>
References: <32765@nixpkgs.nixlore.dev> <32765.patch.2a58b1ec908a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32765#discussion_r157374080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/default.nix b/pkgs/applications/networking/instant-messengers/rambox/default.nix
> @@ -12,6 +12,17 @@ let
>      };
>      sencha = callPackage ./sencha {};
>    };
> +  # https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352203170
> +  electron_1_7 = electron.overrideAttrs (oldAttrs: rec {

maybe also add a command to reevaluate this decision in future versions of rambox.
