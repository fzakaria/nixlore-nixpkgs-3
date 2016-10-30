From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make netcat-openbsd the default netcat
Date: Sun, 30 Oct 2016 12:38:33 +0000
Message-ID: <19982.rc85659034@nixpkgs.nixlore.dev>
In-Reply-To: <19982.rc85656834@nixpkgs.nixlore.dev>
References: <19982@nixpkgs.nixlore.dev> <19982.rc85656834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19982#discussion_r85659034
X-GitHub-Login: sternenseemann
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

Oh, it is not needed indeed, let me fix that.
