From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Thu, 19 Nov 2026 16:31:57 +0000
Message-ID: <566470.rc4631826609@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.91daaee623fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4631826609
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119163157.EAgIqIer8D_U4TALgGFzPVP42aKYr0NPT5UhPE6NTbw@z>

> diff --git a/nixos/tests/t3code.nix b/nixos/tests/t3code.nix
> @@ -0,0 +1,20 @@
> [...]
> +    machine.fail("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'Failed to flush telemetry'")
> +    machine.succeed("su - t3code -c 't3 auth pairing create --json' | grep credential")
> +    machine.succeed("su - t3code -c 'mkdir project && t3 project add project && t3 thread start --provider codex --model gpt-6-astra project hello'")
> +    machine.wait_until_succeeds("journalctl _SYSTEMD_USER_UNIT=t3code.service | grep 'Agent scopes are on'")
> +    machine.wait_until_succeeds("grep -l 't3code-codex-.*\\.scope' /proc/$(pgrep -u t3code -f 'codex app-server' | head -1)/cgroup")
> +  '';
> +
> +  meta.maintainers = with lib.maintainers; [ jakob1379 ];

I would like to co-maintain it

```suggestion
  meta.maintainers = with lib.maintainers; [
    iamanaws
    jakob1379
  ];
```
