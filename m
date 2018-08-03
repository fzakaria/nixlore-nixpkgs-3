From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/curator: init elasticsearch curator
Date: Fri, 03 Aug 2018 00:27:45 +0000
Message-ID: <44340.rc207412881@nixpkgs.nixlore.dev>
In-Reply-To: <44340.r143021715@nixpkgs.nixlore.dev>
References: <44340@nixpkgs.nixlore.dev> <44340.r143021715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44340#discussion_r207412881
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/curator.nix b/nixos/modules/services/search/curator.nix
> @@ -0,0 +1,93 @@
> [...]
> +      name = "action.yaml";
> +      text = cfg.actionYAML;
> +    };
> +in {
> +
> +  options.services.curator = {
> +
> +    enable = mkOption {

Maybe use [mkEnableOption](https://github.com/NixOS/nixpkgs/blob/master/lib/options.nix#L27) here.
