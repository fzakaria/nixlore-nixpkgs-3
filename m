From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: exclude default files recursively
Date: Fri, 20 Nov 2026 19:35:38 +0000
Message-ID: <590057.rc4646832809@nixpkgs.nixlore.dev>
In-Reply-To: <590057.rc4628875080@nixpkgs.nixlore.dev>
References: <590057@nixpkgs.nixlore.dev> <590057.rc4628875080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590057#discussion_r4646832809
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120193538.n8WPqmFMW8N2fTGdwYWzeDb4ruKNX_--TciPDGivCLc@z>

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -16,7 +16,7 @@
>        "*.patch"
>        "*.diff"
>        "package-lock.json"
> -      "pnpm-lock.yaml"
> +      "*/pnpm-lock.yaml"

It seems like it works just with a single `*` already. You can use my PR to test this: https://github.com/NixOS/nixpkgs/pull/569968
