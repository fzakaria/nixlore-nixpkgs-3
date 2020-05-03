From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: compute ESP offset from partitions
Date: Sun, 03 May 2020 02:13:32 +0000
Message-ID: <86623.rc419034958@nixpkgs.nixlore.dev>
In-Reply-To: <86623.rc419034115@nixpkgs.nixlore.dev>
References: <86623@nixpkgs.nixlore.dev> <86623.rc419034115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86623#discussion_r419034958
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86-efi/default.nix b/pkgs/tools/misc/memtest86-efi/default.nix
> @@ -22,19 +28,28 @@ stdenv.mkDerivation rec {
> [...]
> +    ESP_OFFSET=$(sfdisk --json $IMG | jq -r '
> +      # Partition type GUID identifying EFI System Partitions
> +      def ESP_GUID: "C12A7328-F81F-11D2-BA4B-00A0C93EC93B";
> +      .partitiontable |
> +      .sectorsize * (.partitions[] | select(.type == ESP_GUID) | .start)
> +    ')
> +    mkdir $out
> +    mcopy -i $IMG@@$ESP_OFFSET ::'/EFI/BOOT/*' $out/

Good catch; the directory is empty so hopefully this wouldn't affect behaviour in practice, but I added `-s` and `-v` (which will hopefully help flag future discrepancies up in the build logs).
