From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Fri, 27 Mar 2020 10:14:47 +0000
Message-ID: <83438.rc399160699@nixpkgs.nixlore.dev>
In-Reply-To: <83438.rc398805935@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.rc398805935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r399160699
X-GitHub-Login: sorki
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

I'm not sure about this approach at  all, might be better to do this in `PreStart` as well.
