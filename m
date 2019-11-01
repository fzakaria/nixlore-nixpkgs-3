From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yed` fails on 19.09 on some platforms
Date: Fri, 01 Nov 2019 21:19:53 +0000
Message-ID: <72431.c548954717@nixpkgs.nixlore.dev>
In-Reply-To: <72431@nixpkgs.nixlore.dev>
References: <72431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72431#issuecomment-548954717
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going further I've also added a `gdk_scale` parameter for high-DPI screens, but this necessitates using `jdk11`.

```
yed = pkgs.yed.overrideAttrs (attrs: rec {
  version = "3.19.1.1"; # works where "3.19.1" does not
  src = pkgs.fetchzip {
    url = "https://www.yworks.com/resources/yed/demo/${attrs.pname}-${version}.zip";
    sha256 = "0px88rc1slf7n1n8lpk56hf29ppbnnd4lrqfyggihcr0pxmw157c";
  };
  gdk_scale = 2;
  installPhase = ''
    mkdir -p $out/yed
    cp -r * $out/yed
    mkdir -p $out/bin
    makeWrapper ${pkgs.jdk11}/bin/java $out/bin/yed \
      --add-flags "-jar $out/yed/yed.jar --" \
      --set GDK_SCALE ${toString gdk_scale}
  '';
});
```
