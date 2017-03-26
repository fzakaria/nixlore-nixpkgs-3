From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadviser: add storageDriverPasswordFile option
Date: Sun, 26 Mar 2017 11:32:15 +0000
Message-ID: <24341.rc108058277@nixpkgs.nixlore.dev>
In-Reply-To: <24341.rc108051038@nixpkgs.nixlore.dev>
References: <24341@nixpkgs.nixlore.dev> <24341.rc108051038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24341#discussion_r108058277
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cadvisor.nix b/nixos/modules/services/monitoring/cadvisor.nix
> @@ -54,7 +54,29 @@ in {
> [...]
> +
> +          <option>storageDriverPasswordFile</option> takes precedence over <option>storageDriverPassword</option>
> +
> +          Warning: when <option>storageDriverPassword</option> is non-empty this defaults to a file in the
> +          world-readable Nix store that contains the value of <option>storageDriverPassword</option>.
> +
> +          It's recommended to override this with a path not in the Nix store.
> +          Tip: use <link xlink:href='https://nixos.org/nixops/manual/#idm140737318306400>nixops key management</link>

Thanks for the heads up.
