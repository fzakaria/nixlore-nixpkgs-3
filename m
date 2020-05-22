From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Fri, 22 May 2020 10:07:14 +0000
Message-ID: <88434.rc429159608@nixpkgs.nixlore.dev>
In-Reply-To: <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429159608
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

I am not sure this test is solid enough. Depending on the test machine's performance, the reloading might not complete before `http-getter` stops sending requests, so it may not even be tested. If necessary I can write a proper multi-threaded test  that ensures that we keep sending requests until haproxy has finished reloading, and that HTTP connections opened before the reload are still open afterwards.
