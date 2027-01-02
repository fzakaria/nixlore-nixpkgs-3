From: "Vikezor" <Vikezor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/peertube: services.peertube.configureNginx = true fails to build
Date: Sat, 02 Jan 2027 17:20:42 +0000
Message-ID: <610688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610688
X-GitHub-Login: Vikezor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Setting `services.peertube.configureNginx = true` causes build failure because "Directive `add_header` is unsafe inside `if` within a `location` block." We can see this being done for example on [line 808 of the module](https://github.com/NixOS/nixpkgs/blob/11059ad89cac3bcc4be50a035eeceb52e0545eec/nixos/modules/services/web-apps/peertube.nix#L808)

### Steps to reproduce

1. Configure the `peertube` module with `configureNginx = true`
2. Build

### Expected behaviour

A working nginx configuration for Peertube

### Screenshots

_No response_

### Relevant log output

```console
gixy flags: '--skips=default_server_flag,try_files_is_evil_too,proxy_buffering_off,ssl_ecdh_curve'

==================== Results ===================

>> Problem: [if_is_evil] If is evil when used in location context.
Description: The if directive has pitfalls in location context: in some cases it does not do what you expect, but something completely different. In some cases it can even segfault. Avoid it where possible.
Additional info: https://gixy.io/plugins/if_is_evil/
Reason: Directive `add_header` is unsafe inside `if` within a `location` block.
Pseudo config:

server {
        server_name tube.vikezor.click;

        location ^~ /static/redundancy/ {
                if ($request_method = OPTIONS) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                        add_header Access-Control-Max-Age 1728000;
                        add_header Content-Type "text/plain charset=UTF-8";
                        add_header Content-Length 0;
                }

                if ($request_method = GET) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                }
        }

        location ^~ /static/streaming-playlists/ {
                if ($request_method = OPTIONS) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                        add_header Access-Control-Max-Age 1728000;
                        add_header Content-Type "text/plain charset=UTF-8";
                        add_header Content-Length 0;
                }

                if ($request_method = GET) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                }
        }

        location ^~ /static/web-videos/ {
                if ($request_method = OPTIONS) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                        add_header Access-Control-Max-Age 1728000;
                        add_header Content-Type "text/plain charset=UTF-8";
                        add_header Content-Length 0;
                }

                if ($request_method = GET) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                }
        }

        location ^~ /static/webseed/ {
                if ($request_method = OPTIONS) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                        add_header Access-Control-Max-Age 1728000;
                        add_header Content-Type "text/plain charset=UTF-8";
                        add_header Content-Length 0;
                }

                if ($request_method = GET) {
                        add_header Strict-Transport-Security max-age=31536000;
                        add_header Access-Control-Allow-Origin *;
                        add_header Access-Control-Allow-Methods "GET, OPTIONS";
                        add_header Access-Control-Allow-Headers Range,DNT,X-CustomHeader,Keep-Alive,User-Agent,X-Requested-With,If-Modified-Since,Cache-Control,Content-Type;
                }
        }
}

==================== Summary ===================
Total issues:
    Informational: 0
    Low: 0
    Medium: 44
    High: 0
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.5, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

there is no `meta.maintainers` in the module? i guess i'll tag the maintainers of the package
@immae 
@Izorkin 
@stevenroose 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/610688
