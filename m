From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:33:04 +0000
Message-ID: <602901.rc4965459450@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.a18b93dd46d2@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.a18b93dd46d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965459450
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217163304.emyVTeJxW6NydS1fNvaQYEuXVHZMDOqrHYk8vZJgFfA@z>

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

a practical example with e.g. `curl` would be nice.
