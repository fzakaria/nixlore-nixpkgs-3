From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshguard: fix syslog identifiers and pid file
Date: Mon, 28 Jan 2019 09:31:52 +0000
Message-ID: <54495.rc251335148@nixpkgs.nixlore.dev>
In-Reply-To: <54495.rc250783416@nixpkgs.nixlore.dev>
References: <54495@nixpkgs.nixlore.dev> <54495.rc250783416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54495#discussion_r251335148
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

I don't really agree, we shouldn't make changes already for a future version that only potentially (with a low chance) could break it.

But I don't want to hold this PR back just because of this
