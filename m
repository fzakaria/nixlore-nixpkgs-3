From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:34:48 +0000
Message-ID: <25610.rc117177970@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117043365@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117043365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117177970
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
> @@ -0,0 +1,80 @@
> [...]
> +      postStop = "fusermount -u ${cfg.mountPoint}";
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/kbfsfuse ${toString cfg.extraFlags} ${cfg.mountPoint}";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];

Oh right? Okay. I only did this as I saw it implemented in other services (`compton`).  
What with the abstraction layer providing an `enable` param, I think it's the expected behavior that it will take care of also ensuring the package is present on the system, no?
