From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sun, 24 May 2020 15:59:46 +0000
Message-ID: <88434.rc429650718@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429159608@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429159608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429650718
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
> @@ -43,5 +47,13 @@ import ./make-test-python.nix ({ pkgs, ...}: {
> [...]
>      )
> +
> +    with subtest("reload"):
> +        machine.succeed("systemctl reload haproxy")
> +
> +    with subtest("seamless reload"):
> +        machine.systemctl("start haproxy-reloader")
> +        machine.succeed("echo http://localhost:80/index.txt | http-getter -i1 -n8 -l1")

Right, I will change the test to ensure that it's still replying afterwards.
