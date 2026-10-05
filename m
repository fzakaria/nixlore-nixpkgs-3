From: "player131007" <player131007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Deterministic NixOS rw-etc mount ordering
Date: Mon, 05 Oct 2026 09:05:35 +0000
Message-ID: <570131.rc4182334598@nixpkgs.nixlore.dev>
In-Reply-To: <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
References: <570131@nixpkgs.nixlore.dev> <570131.patch.cd29dfc6307e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570131#discussion_r4182334598
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005090535.Fh2E8g_-sSMuspQvfohCWU7gfeQlmR0723vcBikyJTU@z>

> diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
> @@ -167,5 +182,20 @@
>          machine.wait_for_unit("multi-user.target")
>          machine.fail("getfattr -h -n trusted.overlay.opaque /.rw-etc/upper/pam.d")
>          machine.succeed("test -e /etc/pam.d/login")
> +
> +      with subtest("upperdir is used from a separately mounted /.rw-etc"):
> +        separateRwEtc.wait_for_unit("multi-user.target")
> +        separateRwEtc.succeed("findmnt --mountpoint /.rw-etc --source /dev/vdb")
> +        separateRwEtc.succeed("findmnt --kernel --type overlay /etc")

```suggestion
        separateRwEtc.wait_for_unit("etc.mount")
        separateRwEtc.succeed("findmnt --mountpoint /.rw-etc --source /dev/vdb")
```
