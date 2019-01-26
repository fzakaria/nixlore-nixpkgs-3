From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Sat, 26 Jan 2019 13:05:56 +0000
Message-ID: <54495.rc251198840@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc250783416@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc250783416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251198840
X-GitHub-Login: infinisil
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

Is there a reason "exec" wouldn't work though? I doubt they'll make a change that breaks every such service.
