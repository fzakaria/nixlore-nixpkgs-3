From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Wed, 31 Jul 2019 03:32:16 +0000
Message-ID: <63863.rc309026334@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc308849156@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc308849156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r309026334
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile /etc/yggdrasil.conf";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        Restart = "always";
> +
> +        RuntimeDirectory = "yggdrasil";
> +        RuntimeDirectoryMode = "0700";
> +        BindReadOnlyPaths = mkIf configFileProvided
> +          [ "${cfg.configFile}:/run/yggdrasil/configFile.json" ];

> I don't think DynamicUser=true is compatible with allowing group access to the socket, since the group id might be different on successive restarts of the service

Yeah to be fair it is awkward to fix up those permissions, that's what socket units are for more than anything else.

> access could be granted to a group to run yggdrasilctl via a sudoers rule

Eh that's... generally not a good idea for the same reason setuid can go horribly wrong when used with programs that aren't designed to be secure. You could probably make yggdrasilctl do something silly like read out /etc/shadow for you or something.
