From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Wed, 02 Nov 2016 13:42:41 +0000
Message-ID: <20090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Addition of `jackline`, a terminal-based XMPP client purely in OCaml.

For `jackline` added missing dependencies:

* `ptime`
* `tls`
* `notty`
* `otr`
* `erm_xmpp_0_3`

and updated the following packages:

* `x509`
* `cstruct`
* `nocrypto`
* `uutf`
* `uuseg`

This PR also incudes minor fixes for:

* ~~~`zarith`~~~ (@vbgl has fixed it on master)
* `ppx_conv_sexp`

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] OS X
   - [ ] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20090
base-commit: 3d847803e717da8459f87687b92565546ab6af95
