From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: restrict network access to Gotenberg & Tika
Date: Mon, 21 Dec 2026 02:23:51 +0000
Message-ID: <605296.rc4996369308@nixpkgs.nixlore.dev>
In-Reply-To: <605296.patch.de094c8b49df@nixpkgs.nixlore.dev>
References: <605296@nixpkgs.nixlore.dev> <605296.patch.de094c8b49df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605296#discussion_r4996369308
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221022351.JIV7bqmHSgULr4wR-qusQwMmd8OyzigptqEBQcE8QBE@z>

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -255,6 +255,19 @@ in
> [...]
> +        default = false;
> +        description = ''
> +          Restrict the service to loopback network access only.
> +
> +          Prevents malicious documents from accessing the network
> +          while keeping the API reachable from localhost.
> +
> +          Keep disabled when wanting Gotenberg & its dependencies to access the network for downloading files or other purposes.

```suggestion
          This prevents potentially malicious documents from accessing the network.
```
