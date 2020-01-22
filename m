From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd: port to Python
Date: Wed, 22 Jan 2020 12:00:40 +0000
Message-ID: <78241.rc369520443@nixpkgs.nixlore.dev>
In-Reply-To: <78241.patch.2c9bff9f6ff0@nixpkgs.nixlore.dev>
References: <78241@nixpkgs.nixlore.dev> <78241.patch.2c9bff9f6ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78241#discussion_r369520443
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -53,50 +53,66 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> -   };
> +    # Test cgroup accounting is enabled
> +    with subtest("systemd cgroup accounting is enabled"):
> +        machine.wait_for_unit("multi-user.target")
> +        machine.succeed(
> +            'systemctl show testservice1.service -p IOAccounting | grep -q "yes"'
> +        )
> +        machine.succeed('systemctl status testservice1.service | grep -q "CPU:"')

```suggestion
        assert "CPU:" in machine.systemctl('status testservice1.service"')
```
