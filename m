From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 10 Mar 2019 23:06:12 +0000
Message-ID: <56265.rc264064056@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc264061609@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc264061609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r264064056
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -36,18 +36,18 @@ with lib;
>  
>      users.groups.clickhouse.gid = config.ids.gids.clickhouse;
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${stateDir} - clickhouse clickhouse - -"
> +      "e ${confDir} - clickhouse clickhouse - -"
> +    ];

`systemd-tmpfiles` shouldn't be seen as a way to solely manage **temporary** files - the name is very misleading. As long as we don't provide an "age", they won't be cleaned up by systemd.

See https://github.com/systemd/systemd/commit/abcb67ceed56a722b9cf352fa27b4ba0076280c5 that updates the systemd's docs in that regard.

We should prefer using it to describe directory structures and files that need to be set up before a service can start, instead of calling commands in PreStart that massage the filesystem to the desired state.

In addition, from `man systemd-tmpfiles`:
> The age field only applies to lines starting with d, D, e, v, q, Q, C, x and X. If omitted or set to "-", no automatic clean-up is done

And on the `--clean` parameter for the `systemd-tmpfiles` command:
>  If this option is passed, all files and directories with an age parameter configured will be cleaned up.

So these tmpfiles aren't cleaned up, as long as we don't specify an age in the corresponding field.
