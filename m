From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fail2ban: 0.10.5 -> 0.11.1
Date: Wed, 04 Dec 2019 10:18:52 +0000
Message-ID: <67931.rc353656541@nixpkgs.nixlore.dev>
In-Reply-To: <67931.rc353580272@nixpkgs.nixlore.dev>
References: <67931@nixpkgs.nixlore.dev> <67931.rc353580272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67931#discussion_r353656541
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -65,88 +191,98 @@ in
> [...]
> +        LogsDirectory = "fail2ban";
> +        LogsDirectoryMode = "0750";
> +        PrivateDevices = "yes";
> +        PrivateTmp = "yes";
> +        ProtectHome = "read-only";
> +        ProtectSystem = "strict";
> +        NoNewPrivileges = "yes";
> +        ReadWriteDirectories = [ "/run/fail2ban" "/var/lib/fail2ban" "/var/log/fail2ban" "/var/tmp" ];

Rechecked. Removed options.
