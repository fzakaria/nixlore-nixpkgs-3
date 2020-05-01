From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:33:17 +0000
Message-ID: <86471.rc418567523@nixpkgs.nixlore.dev>
In-Reply-To: <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.patch.47529bcf7ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418567523
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +    # certain networkd is up and it is able to send out RAs
> +    router.start()
> +    router.wait_for_unit("systemd-networkd.service")
> +
> +    print(router.succeed("networkctl status"))
> +
> +    # After that we can boot the client and wait for the network online target.
> +    # Since we only care abou IPv6 that should not involve waiting for legacy

```suggestion
    # Since we only care about IPv6 that should not involve waiting for legacy
```
