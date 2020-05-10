From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Sun, 10 May 2020 16:57:25 +0000
Message-ID: <87495.rc422670838@nixpkgs.nixlore.dev>
In-Reply-To: <87495.patch.710e8db497b1@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.patch.710e8db497b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r422670838
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -0,0 +1,80 @@
> [...]
> +{
> +  options = {
> +    services.bazarr = {
> +      enable = mkEnableOption "bazarr";
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/bazarr/data";

Isn't /var/lib/bazarr enough? We need to dig into ".../data"?
