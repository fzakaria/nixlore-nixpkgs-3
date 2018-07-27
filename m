From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps: enable systemd support when available
Date: Fri, 27 Jul 2018 08:12:09 +0000
Message-ID: <43817.c408346135@nixpkgs.nixlore.dev>
In-Reply-To: <43817@nixpkgs.nixlore.dev>
References: <43817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43817#issuecomment-408346135
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dug deeper into this issue, as VM tests were still failing. Short story is that during tests `procps`/`systemd` is evaluated with stdenv `bootstrap-stage4-stdenv-linux` that is not functional enough to build `systemd`.

- Everything starts here https://github.com/NixOS/nixpkgs/blob/43650115e34ea610e53f718d9e02de7222ac0ba2/nixos/modules/misc/documentation.nix#L81-L82
- This pulls in texinfo with interactive flag set
- Looking at texinfo history, I can see that procps dependency (conditionalized on doCheck) was introduced by https://github.com/NixOS/nixpkgs/pull/11527 - https://github.com/NixOS/nixpkgs/blob/aa5184a88dd116b80aa9d75772db860a2dbd431a/pkgs/development/tools/misc/texinfo/5.2.nix#L15
- So the only reason for procps to be pulled in is to run tests, but right now it always happen
- When I start tests using
    ```
    NIX_PATH=nixpkgs=$(pwd) nix-build '<nixpkgs/nixos/tests/boot.nix>'
    ```
  all fails
- Here is the snippet of what chain of derivations is causing this: https://gist.github.com/binarin/9f4cb48211eecf9040cd9269326d32f1
  What's going on here is that `dbus` systemd service tries to pull in `system-path`, which now includes the `texinfoInteractive`
- And for some reason `procps` is evaluated with `bootstrap-stage4-stdenv-linux` stdenv, which is not functional enough to build systemd

As a quick hack I'm going to make a systemd dependency conditional not only on `isLinux`, but also on the absence of `bootstrap` in `stdenv.name`.
Or maybe somebody with more understanding of bootstrap stage layering, fix-points, etc. will chime in with a proper fix.
