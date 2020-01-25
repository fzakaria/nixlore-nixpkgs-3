From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PBIS AD login integration
Date: Sat, 25 Jan 2020 12:47:47 +0000
Message-ID: <78351.rc370931759@nixpkgs.nixlore.dev>
In-Reply-To: <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
References: <78351@nixpkgs.nixlore.dev> <78351.patch.e5bafdb33516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78351#discussion_r370931759
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/pbis.nix b/nixos/modules/services/security/pbis.nix
> @@ -0,0 +1,148 @@
> [...]
> +        done
> +        $REGSHELL set_value '[HKEY_THIS_MACHINE\Services\lwio\Parameters\Drivers]' 'Load' 'rdr'
> +        $REGSHELL set_value '[HKEY_THIS_MACHINE\Services\lsass]' 'Dependencies' 'netlogon lwio lwreg rdr'
> +        $REGSHELL set_value '[HKEY_THIS_MACHINE\Services\eventlog]' 'Dependencies' ""
> +        $REGSHELL set_value '[HKEY_THIS_MACHINE\Services\dcerpc]' 'Arguments' ""
> +        $REGSHELL set_value '[HKEY_THIS_MACHINE\Services\lsass\Parameters\Providers\ActiveDirectory]' Path '${cfg.package}/lib/lsa-provider/ad_open.so'
> +        ${pbis}/bin/lwsm shutdown
> +        exec ${pbis}/bin/lwsmd --start-as-daemon

If you don't pass `--start-as-daemon` will this run in the foreground as a `Type = "simple";` service?
