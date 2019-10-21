From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix building with musl on GCC 8
Date: Mon, 21 Oct 2019 16:54:59 +0000
Message-ID: <71480.rc337128336@nixpkgs.nixlore.dev>
In-Reply-To: <71480.patch.08ec575c93c0@nixpkgs.nixlore.dev>
References: <71480@nixpkgs.nixlore.dev> <71480.patch.08ec575c93c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71480#discussion_r337128336
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -40,7 +40,21 @@ callPackage ./common.nix { inherit stdenv; } {
> [...]
> +        # TODO: This (returning a string or `null`, instead of a list) is to
> +        #       not trigger a mass rebuild due to the introduction of the
> +        #       musl-specific flags below.
> +        #       At next change to non-musl glibc builds, remove this `then`
> +        #       and the above condition, instead keeping only the `else` below.
> +        then (if withGd then "-Wno-error=stringop-truncation" else null)
> +        else
> +          builtins.concatLists [

I don't think this adds spaces properly. You can just use a list here and get the space here:
```
with import <nixpkgs> {};
let
  builder = builtins.toFile "builder.sh" ''
    echo $NIX_CFLAGS_COMPILE
  '';
in derivation {
  name = "test";
  builder = "${pkgs.bash}/bin/sh";
  args = [ "-e" builder ];
  NIX_CFLAGS_COMPILE = ["-l1" "-l2"];
  system = builtins.currentSystem;
}
```
