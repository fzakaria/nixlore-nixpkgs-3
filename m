From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Wed, 27 May 2020 09:58:11 +0000
Message-ID: <88434.rc431000072@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc430270200@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc430270200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r431000072
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
> @@ -43,5 +45,12 @@ import ./make-test-python.nix ({ pkgs, ...}: {
>      assert "haproxy_process_pool_allocated_bytes" in machine.succeed(
>          "curl -k http://localhost:80/metrics"
>      )
> +
> +    with subtest("reload"):
> +        machine.succeed("systemctl reload haproxy")
> +        sleep(1)

Done.
