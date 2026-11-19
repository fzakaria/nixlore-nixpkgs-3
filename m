From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Thu, 19 Nov 2026 16:31:18 +0000
Message-ID: <566470.rc4631818240@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4631818240
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119163118.ff0Vygf2xLk2O_wtOXc3T1u4hdN7wzrwb8niSzZUHVU@z>

> diff --git a/nixos/tests/t3code.nix b/nixos/tests/t3code.nix
> @@ -0,0 +1,20 @@
> [...]
> +  nodes.machine.services.t3code.enable = true;
> +
> +  testScript = ''
> +    machine.wait_for_unit("user@1000.service")
> +    machine.wait_for_unit("t3code.service", "t3code")
> +    machine.wait_until_succeeds("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'T3 Code server is ready'")
> +    machine.succeed("curl --fail -s --max-time 10 http://127.0.0.1:3773/ | grep -i '<html'")
> +    machine.fail("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'Failed to flush telemetry'")

upstream removed this log line in 0.1.0, so the check can never fail

```suggestion
```
