From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Redshift add early startup option, rewrite to use toINI and add more options
Date: Wed, 02 Oct 2019 22:40:19 +0000
Message-ID: <57975.rc330802013@nixpkgs.nixlore.dev>
In-Reply-To: <57975.patch.81e39a13f35b@nixpkgs.nixlore.dev>
References: <57975@nixpkgs.nixlore.dev> <57975.patch.81e39a13f35b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57975#discussion_r330802013
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -94,6 +123,15 @@ in {
>        '';
>      };
>  
> +    extraConfig = mkOption {
> +      type = types.attrsOf types.string;

```suggestion
      type = types.attrsOf types.lines;
```
