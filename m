From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sun, 15 Nov 2026 15:30:42 +0000
Message-ID: <587965.rc4579012391@nixpkgs.nixlore.dev>
In-Reply-To: <587965.patch.835ec82aca07@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.patch.835ec82aca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4579012391
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115153042.xZewXlXnuXNV08_OpWXU2ywFWi43YrT_JdI69pfRLlA@z>

> diff --git a/nixos/modules/system/boot/binfmt.nix b/nixos/modules/system/boot/binfmt.nix
> @@ -310,6 +401,47 @@ in
> [...]
> +        # handlers.
> +        services.binfmt-bpf-handlers = {
> +          description = "Register BPF binfmt_misc handlers";
> +          documentation = [
> +            "https://docs.kernel.org/admin-guide/binfmt-misc.html#bpf-backed-handlers"
> +          ];
> +          before = [
> +            "systemd-binfmt.service"

Have you mentioned the bpf feature to upstream systemd? This logic might be better to integrate into the existing systemd service.
