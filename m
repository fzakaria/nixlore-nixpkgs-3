From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to package Manager.io
Date: Wed, 29 Oct 2025 21:15:03 +0000
Message-ID: <30926.c3464078266@nixpkgs.nixlore.dev>
In-Reply-To: <30926@nixpkgs.nixlore.dev>
References: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926#issuecomment-3464078266
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be working for me:
>
> ```
> { config, pkgs, lib, ... }:
> 
> let
>   managerServer = pkgs.stdenv.mkDerivation rec {
>     pname = "ManagerServer";
>     version = "{{ args['app_template_args']['managerserver_version'] }}";
> 
>     src = pkgs.fetchurl {
>       url = "https://github.com/Manager-io/Manager/releases/download/{{ args['app_template_args']['managerserver_version'] }}/ManagerServer-linux-x64.tar.gz";
>       hash = "{{ args['app_template_args']['managerserver_hash'] }}";
>     };
> 
>     buildInputs = [ pkgs.patchelf pkgs.dotnet-runtime_8 ];
> 
>     unpackPhase = ''
>       # Create the destination directory and move everything there
>       mkdir -p $out
>       tar -xzf $src -C $out
>     '';
> 
>     installPhase = let
>       # we prepare our library path in the let clause to avoid it becoming part of the input of mkDerivation
>       rpath = lib.makeLibraryPath [
>         pkgs.stdenv.cc.cc # Correct reference for libgcc
>         pkgs.icu # Globalization support
>         pkgs.openssl # SSL support
>       ];
>     in ''
>       # Apply patchelf
>       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
>                --set-rpath "${rpath}" $out/ManagerServer
> 
>       # Create bin directory
>       mkdir -p $out/bin
> 
>       # Create a wrapper script in $out/bin
>       cat > $out/bin/ManagerServer <<EOF
>       #!${pkgs.bash}/bin/bash
>       cd $out
>       exec ./ManagerServer "\$@"
>       EOF
> 
>       chmod +x $out/bin/ManagerServer
>     '';
> 
>     # Optionally, you can set executable permissions
>     meta = {
>       description = "ManagerServer (manager.io) Accounting Software";
>       homepage = "https://manager.io/server";
>       license = pkgs.lib.licenses.unfree; # Adjust license as appropriate
>     };
>   };
> in
> {
>   nixpkgs.config.allowUnfree = true;
>   environment.systemPackages = with pkgs; [
>     managerServer
>   ];
> 
>   users.groups.managerserver.gid = 9002;
> 
>   users.users.managerserver = {
>     uid = 9002;
>     group = "managerserver";
>     isSystemUser = true;
>     description = "ManagerServer User";
>     home = "/var/lib/managerserver";
>     createHome = true;
>   };
> 
>   systemd.services.managerServer = {
>     description = "ManagerServer Service";
>     after = [ "network.target" ];
>     wantedBy = [ "multi-user.target" ];
> 
>     serviceConfig = {
>       User = "managerserver";
>       Group = "managerserver";
>       ExecStart = "${managerServer}/bin/ManagerServer -path /var/lib/managerserver -port 8080";
>       WorkingDirectory = "/var/lib/managerserver";
>       Restart = "always";
>       RestartSec = "5s";
>       Environment = [
>         "ASPNETCORE_ENVIRONMENT=Production"
>         "DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=0"
>         "LD_LIBRARY_PATH=${lib.makeLibraryPath [ pkgs.icu pkgs.openssl ]}"
>       ];
>       ReadWritePaths = [ "/var/lib/managerserver" ];
>     };
>   };
> ```
>
> This gets templated with jinja2 before it's deployed onto the server, so, the version and hash that are surrounded in `{{ ... }}` should be replaced with the version and the hash you want.

That's cool, I realise the desktop app is just a browser wrapper looking at the server. Is that something you could submit a PR to nixpkgs for?
