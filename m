From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Sat, 25 Jan 2020 12:50:54 +0000
Message-ID: <78351.rc370931906@nixpkgs.nixlore.dev>
In-Reply-To: <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r370931906
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +      postStart = with cfg.domainJoin; ''
> +        ${pbis}/bin/pbis-status | grep "Unknown" >/dev/null && {
> +          ${pbis}/bin/domainjoin-cli join ${toString extraOptions} \
> +            ${escapeShellArg domain} \
> +            ${escapeShellArg userName} \
> +            ${optionalString (passwordPath != null) "$(cat ${passwordPath})"} \
> +            >/dev/null 2>&1 || true
> +            # ^ignore errors: pbis's stateful behavior (change PAM module and conf) cause some errors

Is there any indication in return code we could use to differentiate expected errors as opposed to detrimental errors?
