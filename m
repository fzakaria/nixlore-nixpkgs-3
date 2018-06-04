From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] docker, dockerTools: Unpin Go 1.9 (remove Go from Docker closure)
Date: Mon, 04 Jun 2018 12:16:43 +0000
Message-ID: <41435.c394334086@nixpkgs.nixlore.dev>
In-Reply-To: <41435@nixpkgs.nixlore.dev>
References: <41435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41435#issuecomment-394334086
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am figuring-out why:
```nix
{  go ? null, go_1_9 ? null }:    # <---
rec {
  dockerGen = { ... }:
    let
      docker-containerd = containerd.overrideAttrs (oldAttrs: rec {
        go = (if versionAtLeast version "18.05.5-ce" then go else go_1_9);    # <---
        buildInputs = [ removeReferencesTo go ];
      });
    in
    stdenv.mkDerivation ( rec {
      inherit docker-containerd;
      buildInputs = [ removeReferences go ];
    });

  docker_18_03 = dockerGen rec { ... };

  docker_18_05 = dockerGen rec { ... };
}
```
Makes Go to come back.
Note, both in (`18_03` && `18_05`) versions.
