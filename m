From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: make sslCertificate and sslCertificateKey nullable
Date: Tue, 22 May 2018 18:36:39 +0000
Message-ID: <40932.c391096544@nixpkgs.nixlore.dev>
In-Reply-To: <40932@nixpkgs.nixlore.dev>
References: <40932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40932#issuecomment-391096544
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, here's what I'm doing:

```nix
{ config, lib, ... }:

with lib;

let
  inherit (config.networking) hostName;

  overrideVirtualHost = name: vhost: vhost // ({
    forceSSL = true;
  }) // (optionalAttrs (vhost.sslCertificate == null) {
    enableACME = true;
  }) // (optionalAttrs (vhost.serverName == null) {
    serverName = "${name}.${hostName}";
  });
in

{
  options.services.nginx.virtualHosts = mkOption {
    apply = vhosts: mapAttrs overrideVirtualHost vhosts;
  };
}
```
