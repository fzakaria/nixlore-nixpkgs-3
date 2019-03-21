From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roon-server: init 100500363
Date: Thu, 21 Mar 2019 23:47:52 +0000
Message-ID: <51308.rc267997802@nixpkgs.nixlore.dev>
In-Reply-To: <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
References: <51308@nixpkgs.nixlore.dev> <51308.patch.ed65077d3b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51308#discussion_r267997802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/roon-server.nix b/nixos/modules/services/audio/roon-server.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +      serviceConfig = {
> +        Environment = "\"ROON_DATAROOT=${cfg.dataDir}\"";
> +        ExecStart = "${pkgs.bash}/bin/bash ${pkgs.roon-server}/opt/start.sh";
> +        ExecStartPre = "${pkgs.coreutils}/bin/mkdir -p ${cfg.dataDir} && chown ${cfg.user}:${cfg.group} ${cfg.dataDir}";
> +        LimitNOFILE = 8192;
> +        PermissionsStartOnly = true;
> +        User = "${cfg.user}";

Just `User = cfg.user;` works. And you should also set `Group =`
