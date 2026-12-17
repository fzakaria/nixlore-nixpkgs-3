From: "shadow-x78" <shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.4
Date: Thu, 17 Dec 2026 23:05:08 +0000
Message-ID: <603919.rc4970490694@nixpkgs.nixlore.dev>
In-Reply-To: <603919.rc4970000181@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.rc4970000181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4970490694
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    "--set"
> +    "ORBISCREEN_CLIENT_DIR"
> +    "$out/share/orbiscreen/client"
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {

Changed `meta = with lib;` to `meta = {` and qualified each `lib` reference directly.
