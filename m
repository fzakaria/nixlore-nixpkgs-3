From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Mon, 12 Oct 2026 18:41:16 +0000
Message-ID: <572500.rc4251268101@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.609019ea6457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4251268101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261012184116.7r4urlnJqB9g3u51ChODOTvVXzcf7cnfn54vHXSAFYQ@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -1,18 +1,37 @@
> [...]
> +  patchShadowPaths ? false,
> +  # Rootless hypervisors normally get a throwaway user from useradd for each
> +  # sandbox. Set e.g. `{ prefix = "kata-vmm-"; size = 32; }` to instead pick
> +  # one of the users `<prefix>0` .. `<prefix><size - 1>`, which must already
> +  # exist, for hosts where /etc/passwd can't be modified at runtime (NixOS with
> +  # `users.mutableUsers = false`). An optional `lockDir` sets the directory
> +  # holding the lock files (default: /run/kata-vmm-users).
> +  # This patches the source.

```suggestion
```
