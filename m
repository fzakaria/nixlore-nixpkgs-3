From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stunnel: add module
Date: Fri, 29 Dec 2017 01:10:54 +0000
Message-ID: <33151.rc159016285@nixpkgs.nixlore.dev>
In-Reply-To: <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
References: <33151@nixpkgs.nixlore.dev> <33151.patch.0497d296cf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151#discussion_r159016285
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stunnel.nix b/nixos/modules/services/networking/stunnel.nix
> @@ -0,0 +1,213 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    environment.systemPackages = [ pkgs.stunnel ];
> +
> +    environment.etc."stunnel.cfg".text = ''
> +      ${ if cfg.user != null then "setuid = ${ cfg.user }" else "" }
> +      ${ if cfg.group != null then "setgid = ${ cfg.group }" else "" }

```
${optionalString (cfg.user != null) "setuid = ${ cfg.user }"}
```
