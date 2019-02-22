From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Fri, 22 Feb 2019 13:34:13 +0000
Message-ID: <51551.rc259343155@nixpkgs.nixlore.dev>
In-Reply-To: <51551.rc258107610@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.rc258107610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r259343155
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -630,17 +629,30 @@ in
>        }
>      ];
>  
> +    security.wrappers.nginx = {

"chown" must be ran before "${cfg.package}/bin/nginx ... -t", otherwise an error will be observed. More details in https://github.com/NixOS/nixpkgs/pull/48875#pullrequestreview-167403437 and https://github.com/NixOS/nixpkgs/pull/51551#discussion_r239191878
