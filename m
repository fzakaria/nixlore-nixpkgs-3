From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: change the priority of `services.nginx.checkConfig.skips` to be more likely to merge
Date: Sun, 27 Dec 2026 19:26:17 +0000
Message-ID: <608178.patch.acbf807e05aa@nixpkgs.nixlore.dev>
In-Reply-To: <608178@nixpkgs.nixlore.dev>
References: <608178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608178/commits/acbf807e05aab508cf881189ae3d9a568eb5a889
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change, if you try to enable both `frigate` and
`librespeed`, gixy would error out complaining that you turned off
`proxy_request_buffering`. We do add [`proxy_request_buffering` to the
default list of skips](https://github.com/NixOS/nixpkgs/blob/6e3d764031e937b58f127689ab1a43f335fea439/nixos/modules/services/web-servers/nginx/default.nix#L1456-L1457), but that's at priority 1500 (`mkOptionDefault`).
When you enable frigate, it [sets `services.nginx.checkConfig.skips` to
`["proxy_set_header_redefinition"]`](https://github.com/NixOS/nixpkgs/blob/6e3d764031e937b58f127689ab1a43f335fea439/nixos/modules/services/video/frigate.nix#L301-L305), which is at priority 100, so it clobbers the defaults from the nginx module.

I'm not sure if this is the idiomatic way to fix this. An alternative would be to update the
frigate module to use `lib.mkOptionDefault`, but that feels like an awkward pattern to have
to put in every module that adds skips.

Repro (before this change):

```console
$ cat demo.nix
let
  pkgs = import ./. {};
  machine = pkgs.nixos (
    { config, ... }: {
      system.stateVersion = config.system.nixos.release;

      services.frigate = {
        enable = true;
        hostname = "frigate.exampe.com";
      };

      services.librespeed = {
        enable = true;
        domain = "speedtest.example.com";
        frontend = {
          enable = true;
          contactEmail = "me@example.com";
        };
      };
      services.nginx.virtualHosts."speedtest.example.com".enableACME = true;

      # gixy wants a default_server: <https://gixy.io/plugins/default_server_flag/>
      services.nginx.virtualHosts."default.example.com".default = true;
    }
  );
in
machine.config.environment.etc."nginx/nginx.conf".source

$ nix-build ~/tmp/demo.nix
this derivation will be built:
  /nix/store/cx8ixd5ycz2w5va6xmcn4l1giym4da4f-nginx.conf.drv
building '/nix/store/cx8ixd5ycz2w5va6xmcn4l1giym4da4f-nginx.conf.drv'...
gixy flags: '--skips=proxy_set_header_redefinition'
[variable]      INFO    Can't find variable 'go2rtc_stream_proxy' in script '$go2rtc_stream_proxy' inside block 'location /auth {'.

==================== Results ===================

>> Problem: [proxy_buffering_off] Do not disable response or request buffering for upstreams.
Description: Disabling response or request buffering can increase slow-client DoS risk by tying up upstream connections and the backend workers serving them.
Additional info: https://gixy.io/plugins/proxy_buffering_off/
Reason: `proxy_request_buffering` is set to `off`.
Pseudo config:

server {
        server_name speedtest.example.com;

        location /backend/ {
                proxy_request_buffering off;
        }
}

------------------------------------------------

>> Problem: [proxy_buffering_off] Do not disable response or request buffering for upstreams.
Description: Disabling response or request buffering can increase slow-client DoS risk by tying up upstream connections and the backend workers serving them.
Additional info: https://gixy.io/plugins/proxy_buffering_off/
Reason: `proxy_buffering` is set to `off`.
Pseudo config:

server {
        server_name speedtest.example.com;

        location /backend/ {
                proxy_buffering off;
        }
}

==================== Summary ===================
Total issues:
    Informational: 0
    Low: 1
    Medium: 1
    High: 0
```
---
 .../services/web-servers/nginx/default.nix    | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b156d6d844b0..3424feb0d3e6 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1449,15 +1449,6 @@ in
 
         skips = lib.mkOption {
           type = types.listOf types.str;
-          default = [
-            "default_server_flag"
-            # open_file_cache vs stat syscalls
-            "try_files_is_evil_too"
-            # not proxy buffering is sensible for some services
-            "proxy_buffering_off"
-            # we provide recent enough openssl versions
-            "ssl_ecdh_curve"
-          ];
           example = [ "version_disclosure" ];
           description = ''
             List of gixy checks to skip.
@@ -1677,6 +1668,16 @@ in
       };
     };
 
+    services.nginx.checkConfig.skips = [
+      "default_server_flag"
+      # open_file_cache vs stat syscalls
+      "try_files_is_evil_too"
+      # not proxy buffering is sensible for some services
+      "proxy_buffering_off"
+      # we provide recent enough openssl versions
+      "ssl_ecdh_curve"
+    ];
+
     systemd.services = {
       nginx = {
         description = "Nginx Web Server";
