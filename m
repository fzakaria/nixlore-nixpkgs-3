From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p2poolv2: init at 0.21.0
Date: Fri, 20 Nov 2026 16:20:00 +0000
Message-ID: <586845.rc4644855994@nixpkgs.nixlore.dev>
In-Reply-To: <586845.patch.5ba6a0a41736@nixpkgs.nixlore.dev>
References: <586845@nixpkgs.nixlore.dev> <586845.patch.5ba6a0a41736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586845#discussion_r4644855994
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120162000.g3AopIt_l6vmp8vC7Fy7PwGw7Wl8n8ZUqq2LiS46QrE@z>

> diff --git a/pkgs/by-name/p2/p2poolv2/package.nix b/pkgs/by-name/p2/p2poolv2/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  useNextest = true;
> +
> +  cargoTestFlags = [ "--no-fail-fast" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "p2poolv2";
> +    repo = "p2poolv2";
> +    tag = "${finalAttrs.version}";

Add the `v` back here, with `"v${finalAttrs.version}"`
