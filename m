From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orbiscreen: init at 0.53.3
Date: Thu, 17 Dec 2026 22:17:01 +0000
Message-ID: <603919.rc4970000181@nixpkgs.nixlore.dev>
In-Reply-To: <603919.patch.86d868eedf05@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev> <603919.patch.86d868eedf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919#discussion_r4970000181
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217221701.n6-yWny6-vJMAZorjGxXquirdxJ3OtwTkeSri2W8QHs@z>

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

```suggestion
  meta = {
```
A narrower scope is preferred; please move `lib` to only be used where necessary. See #371862.
