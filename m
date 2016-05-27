From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 10:22:25 +0000
Message-ID: <15743.c222112622@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222112622
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
      urxvt-with-plugins = let                                                                                                                                                           
        rxvt_unicode-with-plugins_patched =                                                                                                                                              
          { stdenv, symlinkJoin, rxvt_unicode, makeWrapper, plugins }:                                                                                                                   

          let                                                                                                                                                                            
            rxvt_name = builtins.parseDrvName rxvt_unicode.name;                                                                                                                         

          in symlinkJoin {                                                                                                                                                               
            name = "${rxvt_name.name}-with-plugins-${rxvt_name.version}";                                                                                                                

            paths = [ rxvt_unicode ] ++ plugins;                                                                                                                                         

            buildInputs = [ makeWrapper ];                                                                                                                                               

            postBuild = ''                                                                                                                                                               
              wrapProgram $out/bin/urxvt \                                                                                                                                               
                --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"                                                                                                                   
              wrapProgram $out/bin/urxvtd \                                                                                                                                              
                --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"                                                                                                                   
            '';                                                                                                                                                                          
          };                                                                                                                                                                             
      in pkgs.callPackage rxvt_unicode-with-plugins_patched {                                                                                                              
        rxvt_unicode = urxvt;                                                                                                                                                            
      };                                                                                                                                                                                 
```
