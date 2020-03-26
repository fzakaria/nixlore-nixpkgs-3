From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:39:11 +0000
Message-ID: <83438.rc398805935@nixpkgs.nixlore.dev>
In-Reply-To: <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r398805935
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,471 @@
> [...]
> +        chown postfix ${dataDir}/mail-receiver-environment.json
> +        chmod 400 ${dataDir}/mail-receiver-environment.json
> +      '';
> +      serviceConfig.Type = "oneshot";
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "C  ${dataDir} -    ${user} - - ${cfg.package}/share/discourse"

Will upgrades work when old content is not overwritten by `C`?
