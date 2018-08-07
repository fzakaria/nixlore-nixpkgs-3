From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 09:44:52 +0000
Message-ID: <44556.rc208165533@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208000353@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208000353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208165533
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +    };
> +
> +    svcManager = mkOption {
> +      default = "systemd";
> +      type = types.enum [ "circus" "command" "dummy" "openrc" "systemd" "sysv" ];
> +      description = ''
> +        The behavior to use when executing actions after fetching certs
> +        See: <link xlink:href="https://github.com/cloudflare/certmgr#certmgryaml" />.

Whoops.. c/p error. as for the description. It is changed as part of https://github.com/NixOS/nixpkgs/pull/44556/commits/a94946e1505852aa7d8e0e7700af74e38c38819b.

Regarding other init-systems, yes. We probably won't need them in NixOS. But the `command` service manager is useful, when you just want to execute a verbatim command or script instead of invoking systemd, and `dummy` can be useful for debugging.

I'm personally ok with leaving the list as-is (vendor provided). But if you think so, I'm also happy to remove `circus` `openrc` and `sysv`. As long as default remains to be systemd.
