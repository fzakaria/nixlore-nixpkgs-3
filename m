From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PostGIS/GDAL contain unfree dependencies
Date: Wed, 05 Jul 2017 14:09:43 +0000
Message-ID: <27146.c313114158@nixpkgs.nixlore.dev>
In-Reply-To: <27146@nixpkgs.nixlore.dev>
References: <27146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27146#issuecomment-313114158
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the szip functionality actually used? Quoting https://trac.osgeo.org/gdal/wiki/HDF 

> The szip option is not widely used, and may be omitted for simplicity. 

szip license see https://support.hdfgroup.org/doc_resource/SZIP/

@0xABAB I am not sure I understand. We can certainly include szip in nixpkgs, but as far as I know Hydra does not build unfree software and having unfree software in PostGIS is annoying for deployments. So I am arguing to disable szip by default, and you can enable it again e.g. in your ~/.config/nixpkgs/config.nix using an override. Patch I am proposing: https://github.com/phile314-fh/nixpkgs/commit/a1ec03a22333019ea20ff84a54980419816f0732 (waiting for tests to finish now)

cc @knedlsepp
