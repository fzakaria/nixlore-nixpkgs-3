From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: 0.8.7 -> 0.9.3
Date: Mon, 01 Jul 2019 19:58:46 +0000
Message-ID: <63854.c507403471@nixpkgs.nixlore.dev>
In-Reply-To: <63854@nixpkgs.nixlore.dev>
References: <63854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63854#issuecomment-507403471
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is clearly some magic here, as Hashicorp-released binary, packaged with Nix tools, doesn't have this problem and unresolved NVIDIA symbols cause no problems. I'm using this expression:
```
    nomad-binary = pkgs.stdenv.mkDerivation rec {
        name = "nomad-${src.meta.version}";
        src = pkgs.fetchzip rec {
            url = "https://releases.hashicorp.com/nomad/${meta.version}/nomad_${meta.version}_linux_amd64.zip";
            meta.version = "0.9.3";
            sha256 = "1hcz2mqzavimyibb1512gxwmpxn4c9xmca1gqsp0lawq4njc7zgm";
        };
        nativeBuildInputs = [
            pkgs.autoPatchelfHook
        ];
        installPhase = ''
          mkdir -p $out/bin
          cp * $out/bin/
        '';
    };
```
