From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Init privacyIDEA packages and modules
Date: Tue, 21 Apr 2020 19:49:41 +0000
Message-ID: <85687.rc412445153@nixpkgs.nixlore.dev>
In-Reply-To: <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
References: <85687@nixpkgs.nixlore.dev> <85687.patch.f1f0e82c5093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85687#discussion_r412445153
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/privacyidea.nix b/nixos/modules/services/security/privacyidea.nix
> @@ -0,0 +1,296 @@
> [...]
> +          ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
> +          NotifyAccess = "main";
> +          KillSignal = "SIGQUIT";
> +          StandardError = "syslog";
> +        };
> +      };
> +
> +      users.extraUsers.privacyidea = mkIf (cfg.user == "privacyidea") {

Might be nice to use the newer `users.users` instead of `users.extraUsers`.
