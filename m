From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix networkd not restarting on unit changes
Date: Wed, 22 Apr 2020 22:23:56 +0000
Message-ID: <85815.rc413373700@nixpkgs.nixlore.dev>
In-Reply-To: <85815.patch.14395cc68741@nixpkgs.nixlore.dev>
References: <85815@nixpkgs.nixlore.dev> <85815.patch.14395cc68741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85815#discussion_r413373700
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1073,7 +1073,7 @@ in
>  
>        systemd.services.systemd-networkd = {
>          wantedBy = [ "multi-user.target" ];
> -        restartTriggers = attrNames unitFiles;
> +        restartTriggers = map (x: x.source) (attrValues unitFiles);

Please add a more descriptive commit message here. Proposal:

```
nixos/networkd: Fix restartTriggers

1d61efb7f177f7b70c467ab4940fde0a3481d4dc accidentially changed the
restartTriggers of systemd-networkd.service` to point to the attribute name (in
this case, a location relative to `/etc`), instead of the location of the
.network file in the nix store.

This caused systemd-networkd to not get restarted on activation of new
networking config, if the file name hasn't changed.

Fix this, by pointing this back to the location in the nix store.
```
