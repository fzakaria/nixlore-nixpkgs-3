From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy: add all addons
Date: Tue, 27 Aug 2024 11:36:51 +0000
Message-ID: <14671.c2312320822@nixpkgs.nixlore.dev>
In-Reply-To: <14671@nixpkgs.nixlore.dev>
References: <14671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14671#issuecomment-2312320822
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MROvaiz If you’ve never used overlays before it goes like this:

1. Save the contents of https://raw.githubusercontent.com/jpds/nixpkgs/caddy-external-plugins/pkgs/servers/caddy/default.nix as `/etc/nixos/overlay/caddy-custom/default.nix`
2. Create an overlay function in file `/etc/nixos/overlay/default.nix` (this can be extended for adding other external packages later if you want):
```nix
final: prev:

{
   # Updated Caddy with support for including extra modules
   #
   # Source: https://github.com/NixOS/nixpkgs/pull/259275
   caddy-custom = prev.callPackage ./caddy-custom {};
}
```
3. Reference the overlay function from `/etc/configuration.nix`:
```nix
{
   # … other settings …

   # System package customization
   nixpkgs.overlays = [
      (import ./overlay)
   ];

   # … other settings …
}
``` 
4. Override the Caddy derivation used by the Caddy service in whatever file you’re setting `services.caddy` (can also be in `/etc/configuration.nix`):
```nix
{
   services.caddy = {
      package = pkgs.caddy-custom.override {
         externalPlugins = [
            {name = "transform-encoder"; repo = "github.com/caddyserver/transform-encoder"; version = "58ebafa572d531b301fdbc6e2fd139766bac7e8d";}
            {name = "connegmatcher";     repo = "github.com/mpilhlt/caddy-conneg";          version = "v0.1.4";}
         ] ++ (
            # Caddy Layer4 modules
            lib.lists.map (name: {
               inherit name;
               repo = "github.com/mholt/caddy-l4";
               version = "f3a880d4c01c884f4a096ccceb6c6d1e2d1d983d";
            }) ["layer4" "modules/l4proxy" "modules/l4tls" "modules/l4proxyprotocol"]
         );
         vendorHash = "sha256-7cRI65foALEsfYhvdGresq7oma/cIsnVtbq+Gan5DCU=";
      };

      # … other caddy settings …
  };
}
```

Hope this helps!
