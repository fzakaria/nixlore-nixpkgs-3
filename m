From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 22:04:01 +0000
Message-ID: <601808.rc4983838385@nixpkgs.nixlore.dev>
In-Reply-To: <601808.rc4983240853@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.rc4983240853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983838385
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rayfish.nix b/nixos/tests/rayfish.nix
> @@ -0,0 +1,27 @@
> [...]
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_unit("rayfish.service")
> +
> +    with subtest("CLI is installed and runnable"):
> +      machine.succeed("ray --version")
> +
> +    with subtest("rayfish system group exists"):

Done in e2e01861a84c 

I asserted that `/etc/rayfish` is created with root:rayfish 0750 instead of just checking `getent group rayfish`
