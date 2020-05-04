From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: Add basic test
Date: Mon, 04 May 2020 19:15:45 +0000
Message-ID: <85029.rc419667412@nixpkgs.nixlore.dev>
In-Reply-To: <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
References: <85029@nixpkgs.nixlore.dev> <85029.patch.37676e77cb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85029#discussion_r419667412
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -0,0 +1,30 @@
> [...]
> +    machine.start()
> +    machine.wait_for_unit("multi-user.target")
> +
> +    machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
> +
> +    # Ensure we actually booted using systemd-boot
> +    machine.succeed(
> +        "test -e /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"

Where is this magic number coming from?
