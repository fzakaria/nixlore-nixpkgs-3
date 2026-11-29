From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add expandGenerations and extraEntriesPosition options
Date: Sun, 29 Nov 2026 11:04:02 +0000
Message-ID: <594651.rc4731116002@nixpkgs.nixlore.dev>
In-Reply-To: <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
References: <594651@nixpkgs.nixlore.dev> <594651.patch.4ffb4304ee9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594651#discussion_r4731116002
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129110402.FuU_Fkap-LRAlouLeJtzQr0lSGo11pE45glTYaaG99w@z>

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -150,6 +152,36 @@ in
> [...]
> +      default = "end";
> +      type = lib.types.enum [
> +        "end"
> +        "beforeGenerations"
> +      ];
> +      example = "beforeGenerations";
> +      description = ''
> +        Where [](#opt-boot.loader.limine.extraEntries) are placed in the boot menu.

nit: prefer the `{option}boot.loader.limine....` to match the rest of this file (and `rl-2705.section.md` right above). Also might be worth softening line 154 ("appended to the end of limine.conf" -> "appended to the end of `limine.conf` by default") so it doesn't contradict the next sentence.
