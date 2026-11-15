From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sun, 15 Nov 2026 16:59:58 +0000
Message-ID: <587965.rc4579317052@nixpkgs.nixlore.dev>
In-Reply-To: <587965.rc4579012391@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev> <587965.rc4579012391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#discussion_r4579317052
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115165958.nNhzt7RkokHEiw4YYJUlTbLal2aE0FCDGqS4zWOOw30@z>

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

Done.
https://github.com/systemd/systemd/pull/44830
