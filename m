From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacket: init at 0.46.1
Date: Thu, 03 Dec 2026 20:26:56 +0000
Message-ID: <596871.rc4790995529@nixpkgs.nixlore.dev>
In-Reply-To: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev> <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871#discussion_r4790995529
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203202656.71kVC08LG1wEw5zsGerN2Dchug0fQ4HkNG_PvEPjpn8@z>

> diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-fsNuhbCCJ39/kH6FhqgTfuaXDypEhx3neEotRNB8VKU=";
> +  };
> +
> +  cargoHash = "sha256-k6n8YQMNCR1CJiWtuL3wcca6fXH9T4EAN5DTTXn7ngw=";
> +
> +  postPatch = ''
> +    rm .cargo/config.toml

this might warrant a comment as to why we're doing it.
