From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: fix types in reverse path assertion
Date: Tue, 17 Mar 2020 04:59:13 +0000
Message-ID: <82767.rc393445600@nixpkgs.nixlore.dev>
In-Reply-To: <82767.patch.e110f5ecc103@nixpkgs.nixlore.dev>
References: <82767@nixpkgs.nixlore.dev> <82767.patch.e110f5ecc103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82767#discussion_r393445600
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -546,7 +546,7 @@ in
>        options nf_conntrack nf_conntrack_helper=1
>      '';
>  
> -    assertions = [ { assertion = cfg.checkReversePath -> kernelHasRPFilter;
> +    assertions = [ { assertion = (cfg.checkReversePath != false) -> kernelHasRPFilter;

Do you think it would be more readable to say?

```suggestion
    assertions = [ { assertion = cfg.checkReversePath == false || kernelHasRPFilter;
```
