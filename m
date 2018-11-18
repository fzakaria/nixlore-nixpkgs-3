From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bitcoind: add bitcoind service
Date: Sun, 18 Nov 2018 23:41:21 +0000
Message-ID: <50618.rc234468512@nixpkgs.nixlore.dev>
In-Reply-To: <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
References: <50618@nixpkgs.nixlore.dev> <50618.patch.f15118a883d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50618#discussion_r234468512
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bitcoind.nix b/nixos/modules/services/networking/bitcoind.nix
> @@ -0,0 +1,181 @@
> [...]
> +        User = "${cfg.user}";
> +        Group = "${cfg.group}";
> +        ExecStart = "${cfg.package}/bin/bitcoind ${concatStringsSep " " cmdlineOptions}";
> +        StateDirectory = "bitcoind";
> +        PIDFile = "${pidFile}";
> +        Restart = "on-failure";
> +
> +        # Hardening measures

good call!
