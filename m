From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:04:59 +0000
Message-ID: <602901.rc4971016577@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965459450@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965459450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971016577
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000459.VSre08q5b_Q2eE4U1pxV1D6Ci8QybW1CJlAgOWk3o-E@z>

> diff --git a/nixos/tests/hans.nix b/nixos/tests/hans.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    with subtest("the kernel's echo replies are off only while the server runs"):
> +        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 1")
> +        # Hans answers the ping in place of the kernel.
> +        client.succeed("ping -c 3 -W 2 server")
> +        server.systemctl("stop hans")
> +        server.succeed("test $(sysctl -n net.ipv4.icmp_echo_ignore_all) = 0")
> +  '';

Added.
