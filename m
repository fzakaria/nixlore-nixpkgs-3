From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hardened: blacklist old filesystems
Date: Sun, 06 Oct 2019 09:46:05 +0000
Message-ID: <70482.rc331779916@nixpkgs.nixlore.dev>
In-Reply-To: <70482.patch.cc34734208dd@nixpkgs.nixlore.dev>
References: <70482@nixpkgs.nixlore.dev> <70482.patch.cc34734208dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70482#discussion_r331779916
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/hardened.nix b/nixos/modules/profiles/hardened.nix
> @@ -52,6 +52,27 @@ with lib;
>      "ax25"
>      "netrom"
>      "rose"
> +
> +    # Old filesystems

```suggestion
    # Old or rare or insufficiently audited filesystems
```
qnx6 and minix (v3) are actively maintained and used, for example.
