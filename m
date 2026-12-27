From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: change the priority of `services.nginx.checkConfig.skips` to be more likely to merge
Date: Sun, 27 Dec 2026 19:26:16 +0000
Message-ID: <608178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608178
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227192616.Y8ELZ9nTeN8R8CQ1QkZHF5z2SkcDuX6xNk2o9d8lfRs@z>

Before this change, if you try to enable both `frigate` and `librespeed`, gixy would error out complaining that you turned off `proxy_request_buffering`. We do add [`proxy_request_buffering` to the default list of skips](https://github.com/NixOS/nixpkgs/blob/6e3d764031e937b58f127689ab1a43f335fea439/nixos/modules/services/web-servers/nginx/default.nix#L1456-L1457), but that's at priority 1500 (`mkOptionDefault`). When you enable frigate, it [sets `services.nginx.checkConfig.skips` to `["proxy_set_header_redefinition"]`](https://github.com/NixOS/nixpkgs/blob/6e3d764031e937b58f127689ab1a43f335fea439/nixos/modules/services/video/frigate.nix#L301-L305), which is at priority 100, so it clobbers the defaults from the nginx module.

I'm not sure if this is the idiomatic way to fix this. An alternative would be to update the frigate module to use `lib.mkOptionDefault`, but that feels like an awkward pattern to have to put in every module that adds skips.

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
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/608178
base-commit: 7eab1f5677358086448de585323b1b58226654ef
