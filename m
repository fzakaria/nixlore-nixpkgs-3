From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Mon, 28 Jan 2019 03:33:49 +0000
Message-ID: <54495.rc251275502@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc250783416@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc250783416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251275502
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

There *probably* is no reason that ```exec``` shouldn't work so this is just to make things explicit. I'm fully with you - there is normally no point to specify what's already the default but in this case, I think it makes sense to be explicit.
