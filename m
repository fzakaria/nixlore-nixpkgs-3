From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Sat, 26 Jan 2019 05:29:50 +0000
Message-ID: <54495.rc251188967@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc250783416@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc250783416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251188967
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
> @@ -90,52 +90,49 @@ in {
> [...]
> -            RuntimeDirectory = "sshguard";
> -            StateDirectory = "sshguard";
> -            CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
> -         };
> +      unitConfig.Documentation = "man:sshguard(8)";
> +
> +      serviceConfig = {
> +        Type = "simple";

I left this in on purpose, as systemd will be moving towards ```Type = "exec";``` in one of the upcoming versions which will eventually become the default.
