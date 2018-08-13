From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra: 2017-11-21 -> 2018-08-07
Date: Mon, 13 Aug 2018 20:42:58 +0000
Message-ID: <44841.rc209752092@nixpkgs.nixlore.dev>
In-Reply-To: <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
References: <44841@nixpkgs.nixlore.dev> <44841.patch.7682c2fd61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44841#discussion_r209752092
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hydra/default.nix b/nixos/tests/hydra/default.nix
> @@ -37,7 +36,7 @@ in {
>        virtualisation.memorySize = 1024;
>        time.timeZone = "UTC";
>  
> -      environment.systemPackages = [ createTrivialProject pkgs.jq ];
> +      environment.systemPackages = with pkgs; [ createTrivialProject jq bash ];

`bash` is useless
