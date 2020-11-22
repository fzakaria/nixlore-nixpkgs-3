From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Sun, 22 Nov 2020 18:38:05 +0000
Message-ID: <72060.rc528386776@nixpkgs.nixlore.dev>
In-Reply-To: <72060.rc371380335@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.rc371380335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r528386776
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

Somehow, despite the discussion here, the final version of the PR that got merged uses `DynamicUser`. While working on some other issues, I discovered that at some point sanoid failed to clean up its permissions, as show below:
```
---- Permissions on root ---------------------------------------------
Local+Descendent permissions:
	user syncoid destroy,hold,send,snapshot
	user  destroy,mount,snapshot
```
Besides the possible security issue, it also appears to be currently impossible to remove these permissions until https://github.com/openzfs/zfs/pull/10280 makes it into a release.
