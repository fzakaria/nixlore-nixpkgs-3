From: "robinvd" <robinvd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] releaseTools: add channel function
Date: Thu, 03 Aug 2017 20:19:06 +0000
Message-ID: <17681.c320078710@nixpkgs.nixlore.dev>
In-Reply-To: <17681@nixpkgs.nixlore.dev>
References: <17681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17681#issuecomment-320078710
X-GitHub-Login: robinvd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you for your reply, if i understand correctly:

taken from the hydra manual
```nix
let
  pkgs = import <nixpkgs> {};

  jobs = rec {

    tarball =
      pkgs.releaseTools.sourceTarball {
        name = "hello-tarball";
        src = <hello>;
        buildInputs = (with pkgs; [ gettext texLive texinfo ]);
      };

    build =
      { system ? builtins.currentSystem }:

      let pkgs = import <nixpkgs> { inherit system; }; in
      pkgs.releaseTools.nixBuild {
        name = "hello";
        src = jobs.tarball;
        configureFlags = [ "--disable-silent-rules" ];
      };
  };
in
  jobs
```
would become
```nix
#...
      };
    pkgs.releaseTools.channel {
      constituents = jobs;
      name = "my-channel";
      src = ./.;
    };
  };
in
  jobs
```
But i get the error `in job ‘channel’:
cannot coerce a set to a string, at [1m/nix/store/706f0z1h4ffbz1j544mpvd9sjv2v1qsh-rpkg/pkgs.nix[0m:47:7`

EDIT:
constituents has to be a list so `constituents = [ build tarball]` and it works but i get the error `Output limit exceeded` in hydra
