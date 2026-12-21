From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2_2: init at 2.0.0; nixVersions.git: 2.37pre20261202_edcb7373 -> 2.37pre20261220_2984107c
Date: Mon, 21 Dec 2026 10:11:34 +0000
Message-ID: <605333.rc4999644564@nixpkgs.nixlore.dev>
In-Reply-To: <605333@nixpkgs.nixlore.dev>
References: <605333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605333#discussion_r4999644564
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221101134.1w7V0jF1S1LskXo7-GPi3JgPaKZ79Ow6iAKWHQH4VzM@z>

> diff --git a/pkgs/by-name/li/libgit2_2/package.nix b/pkgs/by-name/li/libgit2_2/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +  krb5,
> +  # for passthru.tests
> +  nixVersions,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libgit2";
> +  version = "2.0.0";

Tbh I don't think duplication is well-founded. The existing expression can build both versions. I'm leaning towards adding an entry in all-packages.nix and sprinkling some conditionals in the original libgit2 expression to adapt to the minimal cmake flags changes.
