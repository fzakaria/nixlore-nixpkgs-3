From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Thu, 22 Sep 2016 04:54:36 +0000
Message-ID: <18823.rc79975982@nixpkgs.nixlore.dev>
In-Reply-To: <18823.rc79934331@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.rc79934331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r79975982
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -134,6 +134,9 @@ let
>          --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
>          --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
>          --setenv PATH="$PATH" \
> +        ${if cfg . "additionalCapabilities" or null != null then
> +          ''--capability="${concatStringsSep " " cfg . "additionalCapabilities"}"'' else ""

The problem is that `additionalCapabilities` is not declared at this point and thus `optionalString` fails with "error: attribute ‘additionalCapabilities’ missing":

```
$ cat containers.nix
...
        --setenv PATH="$PATH" \
        ${optionalString (cfg . "additionalCapabilities")
          ''--capability="${concatStringsSep " " cfg . "additionalCapabilities"}" \''
        }
        ${containerInit cfg} "''${SYSTEM_PATH:-/nix/var/nix/profiles/system}/init"
...
# nixos-rebuild test
building Nix...
building the system configuration...
error: attribute ‘additionalCapabilities’ missing, at /home/wlhlm/nixpkgs-17.03pre91280.b32252d/nixos/modules/virtualisation/containers.nix:137:27
(use ‘--show-trace’ to show detailed location information)
```

 Using `or null != false` seems to be a common pattern in nixpkgs.
