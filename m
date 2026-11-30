From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857465@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857465
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.d2kDrZjs-JaJSAZjTVSsKpDeohU8o2d1g34AUjI6xtU@z>

> diff --git a/nixos/tests/openlist.nix b/nixos/tests/openlist.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  testScript = ''
> +    import json
> +
> +    machine.wait_for_unit("openlist.service")
> +
> +    with subtest("Initial admin password is logged"):
> +        machine.wait_until_succeeds("journalctl -u openlist | grep -i 'initial password'")

Let's test the web setup wizard (`/api/public/init_status` + `/api/public/init/setup`) instead of grepping for `initial password`:

```suggestion
    with subtest("Initial setup wizard"):
        machine.wait_for_open_port(5244)
        machine.wait_for_open_port(443)
        status = json.loads(machine.succeed("curl --fail --max-time 10 https://${domain}/api/public/init_status"))
        assert status['data']['initialized'] is False
        machine.succeed("""
            curl --fail -X POST --json '{"username": "admin", "password": "initial-password"}' \
            https://${domain}/api/public/init/setup
        """)
        status = json.loads(machine.succeed("curl --fail --max-time 10 https://${domain}/api/public/init_status"))
        assert status['data']['initialized'] is True
```
