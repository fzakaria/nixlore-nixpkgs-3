From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.pullImage` fails to pull image when behind corporate proxy
Date: Tue, 12 Sep 2017 20:47:17 +0000
Message-ID: <29271.c328979696@nixpkgs.nixlore.dev>
In-Reply-To: <29271@nixpkgs.nixlore.dev>
References: <29271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29271#issuecomment-328979696
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuznero arf, sorry, I forgot to propagate the http proxy env variable...
I've tryied the following expression behind a http proxy and it works for me:
```nix-build -E 'with import <nixpkgs> {}; pkgs.runCommand "pull" {impureEnvVars=pkgs.stdenv.lib.fetchers.proxyImpureEnvVars; outputHashMode="flat"; outputHashAlgo="sha256"; outputHash="01kbwagma1gaplysxdj7r4szgzkqyk03k7ipnxp7027m8bkicyag";} "${pkgs.skopeo}/bin/skopeo copy docker://library/ubuntu docker-archive://$out:ubuntu:latest"'```
