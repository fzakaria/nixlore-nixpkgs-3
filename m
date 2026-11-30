From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857472@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857472
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.uvXjbKxL3OwxhlFVPEs1_t4GkQzeBxOpSCIkZ_7ETJc@z>

> diff --git a/nixos/tests/openlist.nix b/nixos/tests/openlist.nix
> @@ -0,0 +1,127 @@
> [...]
> +            --header 'As-Task: false' \
> +            'https://${domain}/api/fs/form'
> +        """)
> +        result = json.loads(machine.succeed("""
> +          curl -X POST --header 'Authorization: %s' \
> +            --json '{
> +                "path": "/storage1/hello",
> +                "password": "",

nit: add `--fail` to these `curl` calls so HTTP errors fail immediately:

```suggestion
          curl --fail -X PUT --form 'file=@/tmp/hello' \
            --header 'Authorization: {token}' \
            --header 'File-Path: %2Fstorage1%2Fhello' \
            --header 'As-Task: false' \
            'https://${domain}/api/fs/form'
        """)
        result = json.loads(machine.succeed("""
          curl --fail -X POST --header 'Authorization: %s' \
```
