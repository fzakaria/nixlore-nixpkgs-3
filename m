From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdal: python bindings fail on non-NixOS systems
Date: Sun, 23 Aug 2015 14:12:11 +0000
Message-ID: <9386.c133847169@nixpkgs.nixlore.dev>
In-Reply-To: <9386@nixpkgs.nixlore.dev>
References: <9386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9386#issuecomment-133847169
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a suitable `nix-shell`, they appear to work.

```
% nix-shell -p python gdal
$ gdal_merge.py -h
Unrecognised command option: -h
Usage: gdal_merge.py [-o out_filename] [-of out_format] [-co NAME=VALUE]*
                     [-ps pixelsize_x pixelsize_y] [-tap] [-separate] [-q] [-v] [-pct]
                     [-ul_lr ulx uly lrx lry] [-init "value [value...]"]
                     [-n nodata_value] [-a_nodata output_nodata_value]
                     [-ot datatype] [-createonly] input_files
                     [--help-general]
```
