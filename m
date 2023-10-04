From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule appears to fail to find a mod file, even when the go build/go install/go mod download works
Date: Wed, 04 Oct 2023 10:23:49 +0000
Message-ID: <75926.c1746580284@nixpkgs.nixlore.dev>
In-Reply-To: <75926@nixpkgs.nixlore.dev>
References: <75926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75926#issuecomment-1746580284
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into the same problem with [this build](https://github.com/pinpox/nixos-caddy-patched/blob/8b4602da9f79235ce5d81d2e87da0284a440645e/flake.nix)

It has `pkgs.lib.fakeSha256` set, but does not compain about it being wrong. Instead when running `nix buil` it fails with:

```
caddy> go: downloading github.com/mgutz/ansi v0.0.0-20200706080929-d51e80ef957d
caddy> go: downloading github.com/go-logfmt/logfmt v0.6.0
caddy> go: downloading github.com/shurcooL/sanitized_anchor_name v1.0.0
caddy> go: downloading github.com/mattn/go-colorable v0.1.13
caddy> go: downloading github.com/mattn/go-isatty v0.0.19
caddy> internal error: failed to find embedded files of github.com/Microsoft/go-winio: //go:build comment without // +build comment
error: builder for '/nix/store/q71lfphwj6b5lymn7g4xg0hpmpgxph53-caddy-20231004-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > go: downloading github.com/jackc/pgservicefile v0.0.0-20221227161230-091c0ba34f0a
       > go: downloading github.com/golang/snappy v0.0.4
       > go: downloading github.com/golang/glog v1.1.2
       > go: downloading github.com/jackc/chunkreader/v2 v2.0.1
       > go: downloading github.com/mgutz/ansi v0.0.0-20200706080929-d51e80ef957d
       > go: downloading github.com/go-logfmt/logfmt v0.6.0
       > go: downloading github.com/shurcooL/sanitized_anchor_name v1.0.0
       > go: downloading github.com/mattn/go-colorable v0.1.13
       > go: downloading github.com/mattn/go-isatty v0.0.19
       > internal error: failed to find embedded files of github.com/Microsoft/go-winio: //go:build comment without // +build comment
       For full logs, run 'nix log /nix/store/q71lfphwj6b5lymn7g4xg0hpmpgxph53-caddy-20231004-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/xwf8sz0fxhg3685d8afswx627dfxkdix-caddy-20231004.drv' failed to build
```
