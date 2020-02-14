From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hover: init at 0.43.0
Date: Fri, 14 Feb 2020 03:02:37 +0000
Message-ID: <80075.rc379230261@nixpkgs.nixlore.dev>
In-Reply-To: <80075.rc379228240@nixpkgs.nixlore.dev>
References: <80075@nixpkgs.nixlore.dev> <80075.rc379228240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80075#discussion_r379230261
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hover/default.nix b/pkgs/development/tools/hover/default.nix
> @@ -0,0 +1,72 @@
> +{ buildGoPackage, fetchFromGitHub, fetchurl, glfw, libGL, libX11, libXcursor, libXi,
> +  libXinerama, libXrandr, libXxf86vm, makeWrapper, pkgconfig, stdenv, unzip}:
> +
> +buildGoPackage rec {

@jonringer I tried, but it looks like it can't build some submodule :disappointed: 

> these derivations will be built:                                                                                                                                                                           
  /nix/store/xadpp25aznchvd8y2316fc9ig9bgx6s5-hover-unstable-2020-01-23.drv                                                                                                                                
building '/nix/store/xadpp25aznchvd8y2316fc9ig9bgx6s5-hover-unstable-2020-01-23.drv'...
unpacking sources                                                                                                                                                                                         
unpacking source archive /nix/store/sg2545v1p8vfdaf8m2bivx2h2cqis0i4-source                                                                                                                             
source root is source                                                                                                                                                                                    
patching sources                                                                                                                                                                                           
applying patch /nix/store/9zdn36yhwv1lkr97hb0dl0n8lp1vwlfn-fix-assets-path.patch                                                                                                                           
patching file internal/fileutils/assets.go                                                                                                                                                                 
patching file internal/fileutils/file.go                                                                                                                                                                   
applying patch /nix/store/8cgz7xa735a85ywcqlmqx4kd4dcffnck-fix-build-docker.patch                                                                                                                          
patching file cmd/build.go                                                                                                                                                                                 
configuring                                                                                                                                                                                                
preBuildPhase                                                                                                                                                                                             
Archive:  /nix/store/5hdd7rwy9gaxgq163xx47rf30d0a1aw9-libflutter_engine.zip                                                                                                                               
  inflating: flutter_embedder.h                                                                                                                                                                           
  inflating: libflutter_engine.so                                                                                                                                                                         
building                                                                                                                                                                                                  
Building subPackage .                                                                                                                                                                                     
go: downloading github.com/pkg/errors v0.9.1                                                                                                                                                                
go: downloading github.com/otiai10/copy v1.0.2                                                                                                                                                             
go: downloading gopkg.in/yaml.v2 v2.2.8                                                                                                                                                                    
go: downloading github.com/tcnksm/go-latest v0.0.0-20170313132115-e3007ae9052e                                                                                                                             
go: extracting github.com/otiai10/copy v1.0.2                                                                                                                                                              
go: extracting github.com/tcnksm/go-latest v0.0.0-20170313132115-e3007ae9052e                                                                                                                              
go: downloading github.com/logrusorgru/aurora v0.0.0-20200102142835-e9ef32dff381                                                                                                                           
go: downloading github.com/spf13/cobra v0.0.5                                                                                                                                                              
go: downloading github.com/hashicorp/go-version v1.2.0                                                                                                                                                     
go: extracting github.com/hashicorp/go-version v1.2.0
go: downloading golang.org/x/net v0.0.0-20191101175033-0deb6923b6d9
go: downloading github.com/google/go-github v17.0.0+incompatible
go: extracting github.com/pkg/errors v0.9.1
go: extracting gopkg.in/yaml.v2 v2.2.8
go: extracting github.com/logrusorgru/aurora v0.0.0-20200102142835-e9ef32dff381
go: extracting github.com/spf13/cobra v0.0.5
go: downloading github.com/spf13/pflag v1.0.5
go: extracting github.com/spf13/pflag v1.0.5
go: extracting github.com/google/go-github v17.0.0+incompatible
go: downloading github.com/google/go-querystring v1.0.0
go: extracting github.com/google/go-querystring v1.0.0
go: extracting golang.org/x/net v0.0.0-20191101175033-0deb6923b6d9
go: finding github.com/logrusorgru/aurora v0.0.0-20200102142835-e9ef32dff381
go: finding github.com/pkg/errors v0.9.1
go: finding gopkg.in/yaml.v2 v2.2.8
go: finding github.com/otiai10/copy v1.0.2
go: finding github.com/tcnksm/go-latest v0.0.0-20170313132115-e3007ae9052e
go: finding github.com/google/go-github v17.0.0+incompatible
go: finding github.com/google/go-querystring v1.0.0
go: finding github.com/hashicorp/go-version v1.2.0
go: finding golang.org/x/net v0.0.0-20191101175033-0deb6923b6d9
go: finding github.com/spf13/cobra v0.0.5
go: finding github.com/spf13/pflag v1.0.5
github.com/logrusorgru/aurora
github.com/go-flutter-desktop/hover/internal/log
github.com/go-flutter-desktop/hover/internal/androidmanifest
github.com/go-flutter-desktop/hover/internal/build
runtime/cgo
net
github.com/go-flutter-desktop/hover/internal/fileutils
github.com/pkg/errors
gopkg.in/yaml.v2
github.com/go-flutter-desktop/hover/internal/pubspec
github.com/otiai10/copy
os/user
github.com/go-flutter-desktop/hover/cmd/packaging
github.com/go-flutter-desktop/hover/internal/config
github.com/go-flutter-desktop/hover/internal/enginecache
github.com/google/go-querystring/query
github.com/google/go-github/github
github.com/hashicorp/go-version
golang.org/x/net/html/atom
golang.org/x/net/html
github.com/tcnksm/go-latest
github.com/go-flutter-desktop/hover/internal/versioncheck
github.com/spf13/pflag
github.com/spf13/cobra
github.com/go-flutter-desktop/hover/cmd
github.com/go-flutter-desktop/hover
Building subPackage ./assets/app
go: directory assets/app is outside main module
builder for '/nix/store/xadpp25aznchvd8y2316fc9ig9bgx6s5-hover-unstable-2020-01-23.drv' failed with exit code 1
error: build of '/nix/store/xadpp25aznchvd8y2316fc9ig9bgx6s5-hover-unstable-2020-01-23.drv' failed
