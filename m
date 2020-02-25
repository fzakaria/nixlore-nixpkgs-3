From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] StevenBlack-hosts: init at 2.5.52
Date: Tue, 25 Feb 2020 14:14:04 +0000
Message-ID: <80113.rc383903222@nixpkgs.nixlore.dev>
In-Reply-To: <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
References: <80113@nixpkgs.nixlore.dev> <80113.patch.03e9184b587d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80113#discussion_r383903222
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/StevenBlack-hosts.nix b/nixos/modules/services/networking/StevenBlack-hosts.nix
> @@ -0,0 +1,44 @@
> [...]
> +      #TODO: cli setting type
> +      type = with types; attrsOf (
> +        oneOf [bool str (listOf bool) (listOf str)]
> +      );
> +
> +    };
> +    whitelist = mkOption {
> +      description = " List of hosts to allow";

```suggestion
      description = "List of hosts to allow";
```
