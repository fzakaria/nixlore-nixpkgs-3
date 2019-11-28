From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Thu, 28 Nov 2019 09:40:38 +0000
Message-ID: <73989.rc351676428@nixpkgs.nixlore.dev>
In-Reply-To: <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev> <73989.patch.b1c10bc8b225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#discussion_r351676428
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nfs/kerberos.nix b/nixos/tests/nfs/kerberos.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +      # set up kerberos database
> +      server.succeed(
> +          "kdb5_util create -s -r NFS.TEST -P master_key",
> +          "systemctl restart kadmind.service kdc.service",
> +      )
> +      for unit in ["kadmind", "kdc"]:
> +          server.wait_for_unit(f"{unit}.service")

nitpick: same lines of code / easier to read:

```suggestion
    server.wait_for_unit("kadmind.service")
    server.wait_for_unit("kdc.service")
```
