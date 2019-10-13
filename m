From: "ljani" <ljani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: traefik: ship webui
Date: Sun, 13 Oct 2019 20:05:13 +0000
Message-ID: <41378.c541453536@nixpkgs.nixlore.dev>
In-Reply-To: <41378@nixpkgs.nixlore.dev>
References: <41378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41378#issuecomment-541453536
X-GitHub-Login: ljani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a workaround inspired by https://github.com/NixOS/nixpkgs/pull/65166 (for https://github.com/NixOS/nixpkgs/issues/42614) for the time being:

```nix
{ stdenv, fetchurl }:

let
  version = "2.0.2";

  sources = let
    base = "https://github.com/containous/traefik/releases/download/v${version}";
  in {
    "x86_64-linux" = fetchurl {
      url = "${base}/traefik_v${version}_linux_amd64.tar.gz";
      sha256 = "f9adf514fc7ae0e90b88680213d44d59df429d8b68978b4a7ed4f9408fb0ad67";
    };
  };
in stdenv.mkDerivation rec {
  pname = "traefik-bin";
  inherit version;

  src = sources."${stdenv.hostPlatform.system}" or (throw "unsupported system: ${stdenv.hostPlatform.system}");

  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p $bin/bin $out/bin
    mv traefik $bin/bin

    runHook postInstall
  '';

  meta = with stdenv.lib; {
    homepage = https://traefik.io/;
    description = "A modern reverse proxy";
    platforms = [ "x86_64-linux" ];
    license = licenses.mit;
    maintainers = with maintainers; [ hamhut1066 vdemeester ];
  };

   outputs = [ "bin" "out" ];
}
```

I'm not too eager to send a PR since I have no idea what I'm doing, but it seems to work with `services.traefik.package = pkgs.callPackage ./traefik-bin.nix {};` I guess something similar would work for `nixpkgs` as well.

EDIT: This should work for v1.7 as well.
