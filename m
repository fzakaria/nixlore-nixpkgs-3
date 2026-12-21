From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 02:22:59 +0000
Message-ID: <605296.rc4996365407@nixpkgs.nixlore.dev>
In-Reply-To: <605296.patch.effc3f96bd4b@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev> <605296.patch.effc3f96bd4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#discussion_r4996365407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221022259.qae_u_uRbCBi_H6oXbU_K0BsYU95e2lw5QYlfU-V_sQ@z>

> diff --git a/nixos/modules/services/search/tika.nix b/nixos/modules/services/search/tika.nix
> @@ -67,6 +68,19 @@ in
> [...]
> +        default = false;
> +        description = ''
> +          Restrict the service to loopback network access only.
> +
> +          Prevents malicious documents from accessing the network
> +          while keeping the API reachable from localhost.
> +
> +          Keep disabled when wanting Tika & its dependencies to access the network for downloading files or other purposes.

```suggestion
          This prevents potentially malicious documents from accessing the network.
```
