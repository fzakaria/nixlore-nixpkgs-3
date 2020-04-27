From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitAndTools.gitin: init at 0.27.8
Date: Mon, 27 Apr 2020 19:30:43 +0000
Message-ID: <86070.rc416090271@nixpkgs.nixlore.dev>
In-Reply-To: <86070.rc415919776@nixpkgs.nixlore.dev>
References: <86070@nixpkgs.nixlore.dev> <86070.rc415919776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86070#discussion_r416090271
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gitin/default.nix b/pkgs/applications/version-management/git-and-tools/gitin/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub, pkgconfig, libgit2 }:
> +
> +let
> +  libgit2_0_27 = libgit2.overrideAttrs (oldAttrs: rec {

I get this error without it :

```sh
nix-build -A gitAndTools.gitin
# these derivations will be built:
#   /nix/store/c0ln4ca8gq1r0aya77ahdz84vik0raj1-gitin-0.2.3.drv
# building '/nix/store/c0ln4ca8gq1r0aya77ahdz84vik0raj1-gitin-0.2.3.drv'...
# unpacking sources
# unpacking source archive /nix/store/ljsn5lg2ybh2qkag1f8qr71rki3pljlf-source
# source root is source
# patching sources
# configuring
# unpacking source archive /nix/store/wdbn0qm3a3zmw53016cwh9ywyvhwc5h3-template-fb15b89
# unpacking source archive /nix/store/l9cr5h9cakr9vlwqvlann98liaqchsl0-units-f65c72e
# unpacking source archive /nix/store/1c04ch224a6bvkqvsv603y88jhaldwkm-color-daf2830
# unpacking source archive /nix/store/5djl5zmr5fhni1b33i6ia33knjnqyi1v-gia-0055649
# unpacking source archive /nix/store/6snfp9ksg58k7j2rvvgd3sq025dzqp32-gocui-c055c87
# unpacking source archive /nix/store/ggs3nd28qjj2mawfs6jlx4k2w08z5icd-timeago-027f403
# unpacking source archive /nix/store/pjbw04f8y98yccjwxahhamxfpcjv77yz-envconfig-0b417c4
# unpacking source archive /nix/store/lmwldqi5k0kkqz21wssm9y07h275zp7z-go-runewidth-14e809f
# unpacking source archive /nix/store/dcbmk28d2sy1kjjl220y7h4v3fakvvbv-termbox-go-38ba6e5
# unpacking source archive /nix/store/2gaynbl1kv9rx043a4mqxy9shc87iv54-fuzzy-d88f8cb
# unpacking source archive /nix/store/ljdq7xsgi3nnmpw2fjw5kfi124bzi45b-diffparser-7391f21
# unpacking source archive /nix/store/kbhz34cxjjzxv5alxascxmmvyg0cifjy-kingpin.v2-947dcec
# unpacking source archive /nix/store/rsx5370h8mr1xbsg43bn38sq7q9narpj-git2go.v27-6cc7d3d
# building
# runtime/cgo
# github.com/waigani/diffparser
# github.com/fatih/color/vendor/golang.org/x/sys/unix
# github.com/mattn/go-runewidth
# github.com/nsf/termbox-go
# github.com/sahilm/fuzzy
# github.com/justincampbell/timeago
# github.com/kelseyhightower/envconfig
# github.com/jroimartin/gocui
# github.com/alecthomas/template/parse
# github.com/fatih/color/vendor/github.com/mattn/go-isatty
# github.com/fatih/color/vendor/github.com/mattn/go-colorable
# github.com/alecthomas/units
# github.com/fatih/color
# github.com/isacikgoz/gia/editor
# github.com/isacikgoz/gitin/term
# github.com/alecthomas/template
# github.com/isacikgoz/gitin/prompt
# net
# gopkg.in/alecthomas/kingpin.v2
# gopkg.in/libgit2/git2go.v27
# # gopkg.in/libgit2/git2go.v27
# go/src/gopkg.in/libgit2/git2go.v27/git_dynamic.go:10:3: error: #error "Invalid libgit2 version; this git2go supports libgit2 v0.27"
#    10 | # error "Invalid libgit2 version; this git2go supports libgit2 v0.27"
#       |   ^~~~~
# builder for '/nix/store/c0ln4ca8gq1r0aya77ahdz84vik0raj1-gitin-0.2.3.drv' failed with exit code 1
# error: build of '/nix/store/c0ln4ca8gq1r0aya77ahdz84vik0raj1-gitin-0.2.3.drv' failed
```
