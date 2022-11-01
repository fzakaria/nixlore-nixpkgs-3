From: "diamondburned" <diamondburned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Tue, 01 Nov 2022 19:37:55 +0000
Message-ID: <14671.c1299020604@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-1299020604
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be neat if we can have a `caddyPackages` that are `symlinkJoin`ed together into one Go vendor derivation to be used by Caddy. Perhaps something like

```nix
{
  services.caddy.plugins = with pkgs.caddyPackages; [
    caddy-webdav
    (go-get "github.com/mholt/caddy-webdav" "${lib.fakeSha256}") # arbitrary Go path
  ];
}
```
