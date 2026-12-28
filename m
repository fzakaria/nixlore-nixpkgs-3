From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Servarr additional systemd hardening
Date: Mon, 28 Dec 2026 17:13:08 +0000
Message-ID: <594773.rc5076647805@nixpkgs.nixlore.dev>
In-Reply-To: <594773.patch.2ebbc215f334@nixpkgs.nixlore.dev>
References: <594773@nixpkgs.nixlore.dev> <594773.patch.2ebbc215f334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594773#discussion_r5076647805
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
> @@ -90,6 +92,17 @@ in
> [...]
> +        RestrictNamespaces = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET" # ipv4
> +          "AF_INET6" # ipv6
> +        ];
> +        SystemCallFilter = [
> +          "@system-service"
> +        ];

```suggestion
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        RestrictNamespaces = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [
          "@system-service"
          "~@privileged"
        ];
```
