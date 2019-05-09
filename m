From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: add options for declarative device/folder config
Date: Thu, 09 May 2019 07:19:16 +0000
Message-ID: <59985.rc282364513@nixpkgs.nixlore.dev>
In-Reply-To: <59985.patch.58ce06d97b8a@nixpkgs.nixlore.dev>
References: <59985@nixpkgs.nixlore.dev> <59985.patch.58ce06d97b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59985#discussion_r282364513
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -151,6 +383,23 @@ in {
>            RestartForceExitStatus="3 4";
>            User = cfg.user;
>            Group = cfg.group;
> +          ExecStartPre = mkIf (cfg.declarative.cert != null || cfg.declarative.key != null)
> +            "+${pkgs.writer.writeBash "syncthing-copy-keys" ''

`pkgs.writerS.`
