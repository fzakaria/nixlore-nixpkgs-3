From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Sat, 27 Feb 2021 23:24:12 +0000
Message-ID: <67345.rc584204167@nixpkgs.nixlore.dev>
In-Reply-To: <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev> <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#discussion_r584204167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -12,11 +12,26 @@ let
> [...]
> +    isScript() {
> +        local fn="$1"
> +        local fd
> +        local magic
> +        exec {fd}< "$fn"
> +        read -r -n 2 -u "$fd" magic
> +        exec {fd}<&-
> +        if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi

```suggestion
        if [[ "$magic" =~ \#! ]]; then
            return 0
        else
            return 1
        fi
```
