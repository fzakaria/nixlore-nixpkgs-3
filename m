From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-replication: fix build + CVE-2019-16168
Date: Thu, 07 Nov 2019 22:56:49 +0000
Message-ID: <73002.rc343918200@nixpkgs.nixlore.dev>
In-Reply-To: <73002.patch.3fe30616982e@nixpkgs.nixlore.dev>
References: <73002@nixpkgs.nixlore.dev> <73002.patch.3fe30616982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73002#discussion_r343918200
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13677,6 +13677,14 @@ in
> [...]
>        echo -n "8250984a368079bb1838d48d99f8c1a6282e00bc" > manifest.uuid
>      '';
> +
> +    patchFlags = "-p0";
> +    patches = [
> +      # Fixes CVE-2019-16168 for non-amalgamated 3.27.2 as the other patch used
> +      # within the sqlite package itself does not apply here.
> +      ../development/libraries/sqlite/cve_2019_16168_327_backport.patch

It might be a nit-pick but could you please use dashes (`-`) for the CVE identifier. Vulnix and others are using patch names to figure out if a CVE has potentiallly been addressed by a patch.
