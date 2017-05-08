From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: enableSSL description: clarify that HTTP is disabled; #25533
Date: Mon, 08 May 2017 03:46:27 +0000
Message-ID: <25604.c299766469@nixpkgs.nixlore.dev>
In-Reply-To: <25604@nixpkgs.nixlore.dev>
References: <25604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25604#issuecomment-299766469
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to complicate this a bit, documentation already talks about this

https://github.com/edanaher/nixpkgs/blob/9a9222cbf91f016d2ad2a7df6ab8dc022ceb4914/nixos/modules/services/web-servers/nginx/vhost-options.nix#L29

Also, we shouldn't ask users to break abstraction (the `extraConfig`). The better solution is to adopt multiple ports option, just like [apache-httpd did](https://nixos.org/nixos/options.html#services.httpd.listen). Something like

```
ports = mkOption {
   type = with types; listOf (either int (submodule ...));
   default = [];
 };
 enableHTTP = mkOption {
   type = types.bool;
   default = true;
   description = ''Whether to listen on 80 port. This is always false if forceSSL specified.'';
 };
 enableHTTPS = mkOption {
   type = types.bool;
   default = false;
   description = ''Whether to listen on 443 port and enable TLS/SSL support for this virtual host.'';
 };
```
Here we show that nginx can listen on multiple ports and allow user to control 80 port (which is listened by default). As for me, it is strange to have configuration `enableHTTPS = true; enableHTTP = false; forceSSL = false;`, but this is exactly what current nginx module allows.
