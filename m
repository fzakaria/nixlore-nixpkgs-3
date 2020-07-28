From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Tue, 28 Jul 2020 09:15:54 +0000
Message-ID: <74316.rc461439077@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc453945017@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc453945017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r461439077
X-GitHub-Login: tekeri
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

FYI: This changeset is intended to be used with `nixops-container` backend. https://github.com/NixOS/nixops/issues/1226
I'm internally using it and It works over 1 year with networking and bind-mounts.
