From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locate: Clarify mlocate warning message
Date: Wed, 25 Mar 2020 20:08:42 +0000
Message-ID: <79239.rc398136841@nixpkgs.nixlore.dev>
In-Reply-To: <79239.patch.db28ce35357c@nixpkgs.nixlore.dev>
References: <79239@nixpkgs.nixlore.dev> <79239.patch.db28ce35357c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79239#discussion_r398136841
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -127,7 +127,7 @@ in {
>        { LOCATE_PATH = cfg.output;
>        };
>  
> -    warnings = optional (isMLocate && cfg.localuser != null) "mlocate does not support searching as user other than root"
> +    warnings = optional (isMLocate && cfg.localuser != null) "mlocate updatedb will run as root (silence with services.locate.localuser = null)"

```suggestion
    warnings = optional (isMLocate && cfg.localuser != null) "mlocate does not support the services.locate.localuser option, updatedb will run as root. (silence with services.locate.localuser = null)"
```
