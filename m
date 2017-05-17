From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Wed, 17 May 2017 16:02:31 +0000
Message-ID: <25610.rc117043940@nixpkgs.nixlore.dev>
In-Reply-To: <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.patch.90c0f767630a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117043940
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keybase.nix b/nixos/modules/services/networking/keybase.nix
> @@ -0,0 +1,47 @@
> [...]
> +    systemd.user.services.keybase = {
> +      description = "Keybase service";
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/keybase service --auto-forked
> +        '';
> +        Restart = "on-failure";
> +      };

We should probably harden things a little for both keybase and kbfs. ```PrivateTmp = true``` springs to mind.
