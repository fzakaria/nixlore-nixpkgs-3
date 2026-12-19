From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: wait between restarts
Date: Sat, 19 Dec 2026 03:43:07 +0000
Message-ID: <602259.rc4986001988@nixpkgs.nixlore.dev>
In-Reply-To: <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
References: <602259@nixpkgs.nixlore.dev> <602259.patch.7095fda04162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602259#discussion_r4986001988
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-late-environment-file.nix b/nixos/tests/sssd-late-environment-file.nix
> @@ -0,0 +1,39 @@
> [...]
> +    '';
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +    machine.fail("systemctl is-active sssd.service")
> +    # Wait past the 50 s start limit window before the file appears.
> +    machine.sleep(70)

A 70s sleep in a VM test wired into all-tests.nix and sssd.passthru.tests adds quite a bit of idle time to every Hydra and nixpkgs-review run just to check systemd's restart timing.
