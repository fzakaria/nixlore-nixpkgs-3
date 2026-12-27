From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: do not add add `proxyWebsockets` unless we're actually proxy passing
Date: Sun, 27 Dec 2026 20:12:02 +0000
Message-ID: <608199.patch.e18bee17cf04@nixpkgs.nixlore.dev>
In-Reply-To: <608199@nixpkgs.nixlore.dev>
References: <608199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608199/commits/e18bee17cf048a0089926cefbbeee6daa6f678da
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is analogous to other nearby code (we do something very similar
with `config.recommendedProxySettings` below)

This also fixes a gixy error if you configure a location with
`proxyWebsockets`, `recommendedProxySettings`, but *no* `proxyPass`.
This happens in my fleet because I just unconditionally enable both
`proxyWebsockets` and `recommendedProxySettings`, which affects my
locations with no `proxyPass` as well.

Here's an example of a previously problematic configuration:

```console
$ cat demo.nix
let
  pkgs = import ./. { };
  machine = pkgs.nixos (
    { config, ... }: {
      system.stateVersion = config.system.nixos.release;

      services.nginx = {
        enable = true;
        recommendedProxySettings = true;
        virtualHosts."default.example.com" = {
          locations."/" = {
            proxyWebsockets = true;
            extraConfig = ''
              default_type text/plain;
              return 200 "Hello, world!";
            '';
          };
        };
      };
    }
  );
in
machine.config.environment.etc."nginx/nginx.conf".source

$ nix-build ./demo.nix
this derivation will be built:
  /nix/store/v747yrzpkmdx2i6acqbjaicx6j017pv1-nginx.conf.drv
building '/nix/store/v747yrzpkmdx2i6acqbjaicx6j017pv1-nginx.conf.drv'...
gixy flags: '--skips=default_server_flag,try_files_is_evil_too,proxy_buffering_off,ssl_ecdh_curve'

==================== Results ===================

>> Problem: [proxy_set_header_redefinition] Nested "proxy_set_header" drops parent headers.
Description: "proxy_set_header" or "grpc_set_header" at a nested level replaces the whole set of headers inherited from parent levels.
Additional info: https://gixy.io/plugins/proxy_set_header_redefinition/
Reason: Headers declared in higher scopes `host`, `x-forwarded-for`, `x-forwarded-host`, `x-forwarded-proto`, `x-forwarded-server`, `x-real-ip` are not effective here.
Pseudo config:

proxy_set_header Host $host;
proxy_set_header X-Real-IP $remote_addr;
proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
proxy_set_header X-Forwarded-Proto $scheme;
proxy_set_header X-Forwarded-Host $host;
proxy_set_header X-Forwarded-Server $hostname;

server {
        server_name default.example.com;

        location / {
                proxy_set_header Upgrade $http_upgrade;
                proxy_set_header Connection $connection_upgrade;
        }
}

==================== Summary ===================
Total issues:
    Informational: 0
    Low: 0
    Medium: 1
    High: 0
...
```

With this change, it builds fine. Note how the `proxy_set_header`
directives no longer show up in the `location` block:

```console
$ nix-build demo.nix
$ nix-build ./demo.nix && cat ./result
/nix/store/x2jn73wv2j4ipaa7vvvrvjxib947kfiq-nginx.conf
...
http {
    ...
    include /nix/store/g649qc0fn1ldp5p18nhjrf3xdbjyfd6w-nginx-recommended-proxy_set_header-headers.conf;
    ...
    server {
        ...
        server_name default.example.com;
        location / {
            default_type text/plain;
            return 200 "Hello, world!";
        }
    }
}
```
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b156d6d844b0..eba654a5276b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -577,7 +577,7 @@ let
             set $nix_proxy_target "${config.proxyPass}";
             proxy_pass $nix_proxy_target;
           ''}
-          ${optionalString config.proxyWebsockets ''
+          ${optionalString (config.proxyPass != null && config.proxyWebsockets) ''
             proxy_http_version 1.1;
             proxy_set_header Upgrade $http_upgrade;
             proxy_set_header Connection $connection_upgrade;
