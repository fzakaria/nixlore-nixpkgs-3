From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd: port to Python
Date: Thu, 23 Jan 2020 00:11:27 +0000
Message-ID: <78241.rc369873881@nixpkgs.nixlore.dev>
In-Reply-To: <78241.rc369520248@nixpkgs.nixlore.dev>
References: <78241@nixpkgs.nixlore.dev> <78241.rc369520248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78241#discussion_r369873881
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -53,50 +53,66 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
> +        machine.shutdown()
> +        machine.wait_for_unit("multi-user.target")
> +        machine.succeed("test -e /tmp/shared/shutdown-test")
> +
> +    # Test settings from /etc/sysctl.d/50-default.conf are applied
> +    with subtest("systemd sysctl settings are applied"):
> +        machine.wait_for_unit("multi-user.target")
> +        machine.succeed('sysctl net.core.default_qdisc | grep -q "fq_codel"')

:+1:
