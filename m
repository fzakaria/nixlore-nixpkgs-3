From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: add check for invalid configuration
Date: Wed, 14 Oct 2026 04:03:47 +0000
Message-ID: <546421.rc4266645677@nixpkgs.nixlore.dev>
In-Reply-To: <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
References: <546421@nixpkgs.nixlore.dev> <546421.patch.d41c43b01de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546421#discussion_r4266645677
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261014040347.KTlIzeQJ-ZrsfyyIxepvQIbtdZvuo4JHb6ox1MKKlu8@z>

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -153,6 +157,42 @@ in
> [...]
> +            inherit (cfg) packages;
> +            inherit configDir;
> +          }
> +          ''
> +            shopt -s nullglob
> +
> +            check_path () {
> +              for path in $1/*.conf; do

```suggestion
              for path in "$1"/*.conf; do
```
