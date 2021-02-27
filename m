From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Sat, 27 Feb 2021 23:23:50 +0000
Message-ID: <67345.rc584204133@nixpkgs.nixlore.dev>
In-Reply-To: <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev> <67345.patch.9366c4c826ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#discussion_r584204133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
> @@ -12,11 +12,26 @@ let
>  
>      userData=/etc/ec2-metadata/user-data
>  
> +    isScript() {
> +        local fn="$1"
> +        local fd
> +        local magic

```suggestion
        local fd magic
```
