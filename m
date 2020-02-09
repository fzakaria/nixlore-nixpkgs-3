From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sun, 09 Feb 2020 23:25:35 +0000
Message-ID: <72060.rc376826272@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc371380335@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc371380335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r376826272
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,226 @@
> [...]
> +
> +      systemd.services.sanoid = {
> +        description = "Sanoid snapshot service";
> +        serviceConfig = {
> +          ExecStartPre = map (pool: lib.escapeShellArgs [
> +            "+/run/booted-system/sw/bin/zfs" "allow"
> +            cfg.user "snapshot,destroy" pool
> +          ]) pools;

If I understand your comment correctly, you are suggesting we forgo `DynamicUser` for now (that would be my choice). I am planning to implement automatic privilege delegation for syncoid (without `DynamicUser`), I've just been busy recently.
