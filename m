From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Fri, 13 Dec 2019 01:37:41 +0000
Message-ID: <72060.rc357451295@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r357451295
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -0,0 +1,151 @@
> [...]
> +        '';
> +      };
> +
> +      sshKey = mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        description = ''
> +          SSH private key file to use to login to the remote system. Can be

Since this should never end up in the nix store, I suggest doing this:
```nix
mkOption {
  apply = mapNullable toString;
  # ...
}
```

With this, when users pass `/foo/some/key`, it will get translated to `"/foo/some/key"`, which won't copy the key into the store, and requires users to provide it at runtime.
