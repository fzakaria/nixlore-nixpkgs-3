From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: update from 1.11.2 to 2.0.0
Date: Thu, 09 Jul 2015 16:55:37 +0000
Message-ID: <8720.c120068286@nixpkgs.nixlore.dev>
In-Reply-To: <8720@nixpkgs.nixlore.dev>
References: <8720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8720#issuecomment-120068286
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [release notes](http://trac.osgeo.org/gdal/wiki/Release/2.0.0-News) list several backward incompatible changes. AFAICT merkartor gets broken:

```
ImportExport/ImportExportGdal.cpp: In member function 'bool ImportExportGdal::import(Layer*, const QByteArray&, bool)':
ImportExport/ImportExportGdal.cpp:451:12: error: 'Open' is not a member of 'OGRSFDriverRegistrar'
     poDS = OGRSFDriverRegistrar::Open( "/vsimem/temp", FALSE );
```

So does openscenegraph.

There are at least to solutions: waiting for upstream changes (https://github.com/openstreetmap/merkaartor/issues/49) or keeping both gdal-1 and gdal-2 in nixpkgs.
