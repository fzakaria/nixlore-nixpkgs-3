From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/nano: Generate nanorc if `syntaxHighlight` enabled
Date: Mon, 14 Jan 2019 22:37:15 +0000
Message-ID: <53968.rc247686577@nixpkgs.nixlore.dev>
In-Reply-To: <53968.rc247682120@nixpkgs.nixlore.dev>
References: <53968@nixpkgs.nixlore.dev> <53968.rc247682120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53968#discussion_r247686577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nano.nix b/nixos/modules/programs/nano.nix
> @@ -2,6 +2,7 @@
>  
>  let
>    cfg = config.programs.nano;
> +  LF = "\n"

I usually do this when testing module changes:

```
{
  test-vm = { pkgs, lib, config, ... }: {
    programs.nano.syntaxHighlight = true;
  };
}
```

And then run something like this:

```
NIX_PATH=nixpkgs=/path/to/nixpkgs/checkout nixos-build-vms vms.nix
```

Finally run `./result/bin/nixos-run-vms` and you get a VM (with passwordless root) where you can play around.
