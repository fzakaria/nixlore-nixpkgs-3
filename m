From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zfsbackup: init at unstable-2019-03-05
Date: Thu, 24 Oct 2019 20:01:58 +0000
Message-ID: <71284.rc338765521@nixpkgs.nixlore.dev>
In-Reply-To: <71284.patch.0fbf0d12d862@nixpkgs.nixlore.dev>
References: <71284@nixpkgs.nixlore.dev> <71284.patch.0fbf0d12d862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71284#discussion_r338765521
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  goDeps = ./deps.nix;
> +
> +  meta = {
> +    description = "Backup ZFS snapshots to cloud storage such as Google, Amazon, Azure, etc";
> +    homepage = "https://github.com/someone1/zfsbackup-go";
> +    license = stdenv.lib.licenses.mit;

```suggestion
    license = lib.licenses.mit;
    maintainers = [ lib.maintainers.xfix ];
```
