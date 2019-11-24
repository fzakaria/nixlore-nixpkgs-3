From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.wordpress: port to python
Date: Sun, 24 Nov 2019 15:02:59 +0000
Message-ID: <73993.rc349928902@nixpkgs.nixlore.dev>
In-Reply-To: <73993.rc349915734@nixpkgs.nixlore.dev>
References: <73993@nixpkgs.nixlore.dev> <73993.rc349915734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73993#discussion_r349928902
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -23,19 +23,26 @@ import ./make-test.nix ({ pkgs, ... }:
> [...]
> +        "systemctl --no-pager show wordpress-init-site2.local.service | grep 'ExecStart=.*status=0'"
> +    )
> +    machine.succeed(
> +        "grep -E '^define.*NONCE_SALT.{64,};\$' /var/lib/wordpress/site1.local/secret-keys.php"
> +    )
> +    machine.succeed(
> +        "grep -E '^define.*NONCE_SALT.{64,};\$' /var/lib/wordpress/site2.local/secret-keys.php"
> +    )

True. something like this might be nice:

```python
for nr in 1, 2:
    machine.wait_for_unit(f"phpfpm-wordpress-site{nr}.local")
    machine.succeed(
        f"curl -L site{nr}.local | grep 'Welcome to the famous'",
        ...
    )
```
