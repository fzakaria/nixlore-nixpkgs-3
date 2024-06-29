From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ship usual Python packages with QGIS
Date: Sat, 29 Jun 2024 16:47:04 +0000
Message-ID: <59842.c2198258635@nixpkgs.nixlore.dev>
In-Reply-To: <59842@nixpkgs.nixlore.dev>
References: <59842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59842#issuecomment-2198258635
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are new to nixos and looking for a working example of how to incorporate new python dependencies into your flake or configuration.nix without recompiling QGIS yourself, maybe this snippet will help you:

```
{
  config,
  pkgs,
  ...
}: {
  environment.systemPackages = with pkgs; [
    (qgis.override {
      extraPythonPackages = ps:
        with ps; [
          numpy
          requests
          debugpy
          future
          matplotlib
          pandas
          geopandas
          plotly
          pyqt5_with_qtwebkit
          pyqtgraph
          rasterio
          sqlalchemy
        ];
    })
    # other packages
  ];
}
```
