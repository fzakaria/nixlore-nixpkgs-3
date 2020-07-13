From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Mon, 13 Jul 2020 21:30:38 +0000
Message-ID: <74316.rc453945017@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r453945017
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +      machine.succeed(
> +          "mkdir -p /var/lib/machines/test-container/{etc,home,srv,tmp,usr,lib} /nix/var/nix/{profiles,gcroots}/per-container/test-container",
> +          "chmod 0700 /var/lib/machines /nix/var/nix/{profiles,gcroots}/per-container",
> +          "touch /var/lib/machines/test-container/etc/os-release",
> +          "machinectl start test-container",
> +          "machinectl terminate test-container",
> +      )

Can you please add a more detailed test to make sure that the machine *actually* works? Some ideas:

* Wait at least for `multi-user.target`.
* Check if networking is fine.
* Check if bind-mounts and restrictions do work.
