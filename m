From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: do not add add `proxyWebsockets` unless we're actually proxy passing
Date: Sun, 27 Dec 2026 20:12:01 +0000
Message-ID: <608199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608199
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is analogous to other nearby code (we do something very similar with `config.recommendedProxySettings` below)

This also fixes a gixy error if you configure a location with `proxyWebsockets`, `recommendedProxySettings`, but *no* `proxyPass`. This happens in my fleet because I just unconditionally enable both `proxyWebsockets` and `recommendedProxySettings`, which affects my locations with no `proxyPass` as well.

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
With this change, it builds fine. Note how the `proxy_set_header` directives no longer show up in the `location` block:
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
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/608199
base-commit: 505f601c857a0321e08a481526177be6333a18a7
