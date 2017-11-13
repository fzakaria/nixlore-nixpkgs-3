From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: makes linux_mptcp.override works
Date: Mon, 13 Nov 2017 10:24:07 +0000
Message-ID: <31596.rc150497036@nixpkgs.nixlore.dev>
In-Reply-To: <31596.patch.affda5236cd0@nixpkgs.nixlore.dev>
References: <31596@nixpkgs.nixlore.dev> <31596.patch.affda5236cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31596#discussion_r150497036
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-mptcp.nix b/pkgs/os-specific/linux/kernel/linux-mptcp.nix
> @@ -43,4 +43,4 @@ import ./generic.nix (args // rec {
>      TCP_CONG_BALIA m
>  
>    '' + (args.extraConfig or "");
> -} // (args.argsOverride or {}))
> +} // args // (args.argsOverride or {}))

It looks like this code was designed to use argsOverride to do what you are doing, not args directly.
In this case, your override should look like

```nix
  pkg.override ({
    argsOverride = {
      modDirVersion="4.9.60+";
      src=pkgs.lib.cleanSource /home/teto/mptcp;
    };
  })
```

Now, this may not be the most obvious way to do it. However, I would prefer to keep this consistent with the other kernel implementations.
