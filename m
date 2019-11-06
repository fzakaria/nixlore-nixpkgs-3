From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 16:15:30 +0000
Message-ID: <72889.rc343188124@nixpkgs.nixlore.dev>
In-Reply-To: <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.patch.0cec061c1e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343188124
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +        RefuseManualStart = true;
> +      };
> +      serviceConfig = {
> +        ExecStart = "${pkgs.lorri}/bin/lorri daemon";
> +        PrivateTmp = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = "read-only";
> +        Restart = "on-failure";

Not sure, it’s certainly more user-friendly, but would we be notified of issues that way?
