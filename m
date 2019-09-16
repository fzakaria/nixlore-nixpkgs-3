From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Mon, 16 Sep 2019 11:15:25 +0000
Message-ID: <68884.rc324619164@nixpkgs.nixlore.dev>
In-Reply-To: <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r324619164
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -110,27 +118,77 @@ in
>        '';
>      };
>  
> +    httpPort = mkOption {
> +      type = types.ints.u16;

There is a `types.port` type which was since the last release you can use here.
