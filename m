From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857468@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857468
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.ZxVK0cVqslrsCm6q0C8H4ilkAi4IemVTOJEyPSKtvTc@z>

> diff --git a/nixos/tests/openlist.nix b/nixos/tests/openlist.nix
> @@ -0,0 +1,127 @@
> [...]
> +        machine.wait_for_open_port(443)
> +
> +    with subtest("Ping"):
> +        assert "pong" in machine.succeed("curl --fail --max-time 10 http://${domain}:5244/ping")
> +        assert "pong" in machine.succeed("curl --fail --max-time 10 https://${domain}/ping")
> +
> +    # Set admin password (the package's binary is named `OpenList`)
> +    machine.succeed("OpenList admin set password --data /var/lib/openlist")

nit: run this as `openlist` so it doesn't risk leaving root-owned sqlite WAL/SHM files in `/var/lib/openlist`:

```suggestion
    machine.succeed("sudo -u openlist OpenList admin set password --data /var/lib/openlist")
```
