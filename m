From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ympd service: Allow webPort to be int
Date: Fri, 12 Apr 2019 16:12:06 +0000
Message-ID: <59362.rc274973591@nixpkgs.nixlore.dev>
In-Reply-To: <59362.patch.31884f788ed3@nixpkgs.nixlore.dev>
References: <59362@nixpkgs.nixlore.dev> <59362.patch.31884f788ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59362#discussion_r274973591
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/ympd.nix b/nixos/modules/services/audio/ympd.nix
> @@ -15,7 +15,7 @@ in {
>        enable = mkEnableOption "ympd, the MPD Web GUI";
>  
>        webPort = mkOption {
> -        type = types.string;
> +        type = types.either types.string types.port; # string for backwards compat

Oh actually one more thing, while you're changing this part of the code, you can also switch to `types.str`, as `types.string` is deprecated.
