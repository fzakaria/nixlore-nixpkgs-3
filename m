From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bazarr
Date: Thu, 21 May 2020 08:51:57 +0000
Message-ID: <87495.rc428528117@nixpkgs.nixlore.dev>
In-Reply-To: <87495.rc422670987@nixpkgs.nixlore.dev>
References: <87495@nixpkgs.nixlore.dev> <87495.rc422670987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87495#discussion_r428528117
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Open ports in the firewall for the bazarr web interface.";
> +      };
> +
> +      listenPort = mkOption {

Unfortunately not. Output from `bazarr --help`:

```
usage: bazarr.py [-h] [-c DIR] [-p PORT] [--no-update [BOOL]] [--debug [BOOL]]
                 [--release-update [BOOL]]

optional arguments:
  -h, --help            show this help message and exit
  -c DIR, --config DIR  Directory containing the configuration (default: /nix/
                        store/l1yj07kwvm3g3pyk2mym8zm3vanbm347-bazarr-v0.8.4.3
                        /src/data)
  -p PORT, --port PORT  Port number (default: 6767)
  --no-update [BOOL]    Disable update functionality (default: False)
  --debug [BOOL]        Enable console debugging (default: False)
  --release-update [BOOL]
                        Enable file based updater (default: False)
```
