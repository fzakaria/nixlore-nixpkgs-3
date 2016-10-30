From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make netcat-openbsd the default netcat
Date: Sun, 30 Oct 2016 10:14:30 +0000
Message-ID: <19982.rc85656834@nixpkgs.nixlore.dev>
In-Reply-To: <19982.patch.e2372502d3d0@nixpkgs.nixlore.dev>
References: <19982@nixpkgs.nixlore.dev> <19982.patch.e2372502d3d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19982#discussion_r85656834
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hibernate.nix b/nixos/tests/hibernate.nix
> @@ -36,7 +36,7 @@ import ./make-test.nix (pkgs: {
>        $machine->waitForShutdown;
>        $machine->start;
>        $probe->waitForUnit("network.target");
> -      $probe->waitUntilSucceeds("echo test | nc -c machine 4444");
> +      $probe->waitUntilSucceeds("echo test | nc -q 0 machine 4444");

Why is the timeout here needed?
