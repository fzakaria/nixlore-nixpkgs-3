From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: fix formating the config file
Date: Mon, 25 Feb 2019 12:24:16 +0000
Message-ID: <56335.rc259800253@nixpkgs.nixlore.dev>
In-Reply-To: <56335.patch.569248b3c2fe@nixpkgs.nixlore.dev>
References: <56335@nixpkgs.nixlore.dev> <56335.patch.569248b3c2fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56335#discussion_r259800253
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -44,23 +44,17 @@ let
> [...]
> -    src = "";
> -    phases = [ "installPhase" ];
> -    installPhase = ''
> -      mkdir $out
> -      awk -f ${awkFormat} ${pre-configFile} | sed '/^\s*$/d' > $out/nginx.conf
> -    '';
> -  };
> +  configFile = pkgs.runCommand "nginx.conf" {} (''

These parenthesis aren't needed
