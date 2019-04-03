From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nzbget: cfg.configFile/cfg.dataDir owned by cfg.user/cfg.group
Date: Wed, 03 Apr 2019 20:07:28 +0000
Message-ID: <58928.rc271910913@nixpkgs.nixlore.dev>
In-Reply-To: <58928.rc271864756@nixpkgs.nixlore.dev>
References: <58928@nixpkgs.nixlore.dev> <58928.rc271864756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58928#discussion_r271910913
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbget.nix b/nixos/modules/services/misc/nzbget.nix
> @@ -61,10 +61,14 @@ in {
>          p7zip
>        ];
>        preStart = ''
> +        if [ ! -d ${cfg.dataDir} ]; then
> +          echo "${cfg.dataDir} directory not found. Creating it."
> +          install -d -o ${cfg.user} -g ${cfg.group} ${cfg.dataDir}

I guess the name `tmpfiles` is a bit misleading. It can be used for non-temporary files as well, which is in fact the main use of it in NixOS. Because this approach is declarative, it is preferred in NixOS.
