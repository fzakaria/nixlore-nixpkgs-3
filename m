From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: use RuntimeDirectory, StateDirectory
Date: Tue, 17 Apr 2018 19:03:25 +0000
Message-ID: <39083.rc182192222@nixpkgs.nixlore.dev>
In-Reply-To: <39083.patch.c1829753dbe8@nixpkgs.nixlore.dev>
References: <39083@nixpkgs.nixlore.dev> <39083.patch.c1829753dbe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39083#discussion_r182192222
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -705,7 +705,6 @@ in
>  
>          # Translated from the upstream contrib/dist/tor.service.in
>          preStart = ''
> -          install -o tor -g tor -d ${torDirectory}/onion ${torRunDirectory}
>            ${pkgs.tor}/bin/tor -f ${torRcFile} --verify-config
>          '';

`serviceConfig.ExecStartPre` can be then used. This saves one derivation because no script has to be created. Also it generates more readable systemd units.
