From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd: port to Python
Date: Thu, 23 Jan 2020 00:11:39 +0000
Message-ID: <78241.rc369873943@nixpkgs.nixlore.dev>
In-Reply-To: <78241.rc369520443@nixpkgs.nixlore.dev>
References: <78241@nixpkgs.nixlore.dev> <78241.rc369520443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78241#discussion_r369873943
X-GitHub-Login: andrew-d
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

:+1:
