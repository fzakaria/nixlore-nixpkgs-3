From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Sat, 11 Aug 2018 15:50:00 +0000
Message-ID: <38024.c412283541@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-412283541
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I've constructed a fixed output derivation here for the libpostal address data:
```nix
   parserTarball = nixpkgs.fetchzip {                                                                                                                         
     url = "https://github.com/openvenues/libpostal/releases/download/v1.0.0/parser.tar.gz";                                                                  
     sha256 = "193fk4x0j9jwvkcva5rir3zw8nhf994q40xyv59da6mlfxpi6w9q";                                                                                         
     stripRoot = false;                                                                                                                                       
   };   
```

along with another derivation to wrap that
```nix
   libpostalData = nixpkgs.stdenv.mkDerivation {                                                                                                              
     name = "libpostal-data";                                                                                                                                 
     buildCommand = ''                                                                                                                                        
       mkdir -p $out/data                                                                                                                                     
       ln -s ${parserTarball}/address_parser $out/data/address_parser                                                                                         
       ln -s ${addressBase}/address_parser/transliteration $out/data/transliteration                                                                          
       ln -s ${addressBase}/address_parser/numex $out/data/numex                                                                                              
       ln -s ${addressBase}/address_parser/address_expansions $out/data/address_expansions                                                                    
     '';                                                                                                                                                      
   }; 
```
and finally the derivation to build `libpostal`
```nix
   libpostalc =                                                                                                                                               
     nixpkgs.stdenv.mkDerivation {                                                                                                                            
       name = "libpostal";                                                                                                                                    
       src = nixpkgs.fetchFromGitHub {                                                                                                                        
         owner = "openvenues";                                                                                                                                
         repo = "libpostal";                                                                                                                                  
         rev = "43795a3d903991d3864926393af10c3ec31a161c";                                                                                                    
         sha256 = "0i6ij3rjlr4zdf3yz83yadnw8cbgswhmd3717nv0br93hahjyd16";                                                                                     
       };                                                                                                                                                     
       buildInputs = with nixpkgs; [ autoreconfHook curl ];                                                                                                   
       configureFlags = [ "--datadir=${libpostalData}/data"                                                                                                   
                          "--disable-data-download"                                                                                                           
                        ];                                                                                                                                    
    };    
```
I'm getting exceptions though when I attempt to use it, the `data` directory can't be found, which is odd, since I'm specifying the directory as a configure flag (see above), and telling `libpostal` where the data lives.

```
  at libpostal_setup_datadir (libpostal.c:266) errno: No such file or directory
ERR   Could not find parser model file of known type
   at address_parser_load (address_parser.c:215) errno: No such file or directory
ERR   Error loading address parser module, dir=(null)
   at libpostal_setup_parser_datadir (libpostal.c:410) errno: No such file or directory
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:266) errno: No such file or directory
ERR   Could not find parser model file of known type
   at address_parser_load (address_parser.c:215) errno: No such file or directory
ERR   Error loading address parser module, dir=(null)
   at libpostal_setup_parser_datadir (libpostal.c:410) errno: No such file or directory
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:266) errno: No such file or directory
ERR   Could not find parser model file of known type
   at address_parser_load (address_parser.c:215) errno: No such file or directory
ERR   Error loading address parser module, dir=(null)
   at libpostal_setup_parser_datadir (libpostal.c:410) errno: No such file or directory
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:266) errno: No such file or directory
ERR   Could not find parser model file of known type
   at address_parser_load (address_parser.c:215) errno: No such file or directory
ERR   Error loading address parser module, dir=(null)
   at libpostal_setup_parser_datadir (libpostal.c:410) errno: No such file or directory
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:266) errno: No such file or directory
ERR   Could not find parser model file of known type
   at address_parser_load (address_parser.c:215) errno: No such file or directory
ERR   Error loading address parser module, dir=(null)
   at libpostal_setup_parser_datadir (libpostal.c:410) errno: No such file or directory
```

cc @7c6f434c @CMCDragonkai @albarrentine any thoughts?
