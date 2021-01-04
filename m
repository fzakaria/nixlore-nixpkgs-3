From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:01:08 +0000
Message-ID: <85827.rc551079063@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551079063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,124 @@
> [...]
> +    SOURCE_DATE_EPOCH = 315532800;
> +
> +    # These aren't, strictly speaking, nix/nixpkgs specific, but I've
> +    # had hell upstreaming them. Pulling from resholve source and
> +    # passing in from resholve.nix
> +    patches = oilPatches;
> +
> +    buildInputs = [ readline cmark py-yajl makeWrapper ];

makeWrapper is a nativeBuildInputs.
