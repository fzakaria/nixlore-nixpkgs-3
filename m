From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kbfs service: init
Date: Thu, 18 May 2017 07:35:22 +0000
Message-ID: <25610.rc117178047@nixpkgs.nixlore.dev>
In-Reply-To: <25610.rc117043940@nixpkgs.nixlore.dev>
References: <25610@nixpkgs.nixlore.dev> <25610.rc117043940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610#discussion_r117178047
X-GitHub-Login: cmacrae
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

Yep, good catch
