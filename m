From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl depends on build-time perl
Date: Thu, 22 Nov 2018 19:22:03 +0000
Message-ID: <50921.c441107459@nixpkgs.nixlore.dev>
In-Reply-To: <50921@nixpkgs.nixlore.dev>
References: <50921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50921#issuecomment-441107459
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, fixd it. Try the following:
```
  85     postInstall =
  86     stdenv.lib.optionalString (!static) ''                                                                                      
  87       # If we're building dynamic libraries, then don't install static                                                          
  88       # libraries.                                                                                                              
  89       if [ -n "$(echo $out/lib/*.so $out/lib/*.dylib $out/lib/*.dll)" ]; then                                                   
  90           rm "$out/lib/"*.a                                                                                                     
  91       fi                                                                                                                        
  92                                                                                                                                 
  93     '' +
  94     ''                                                                                                                          
  95       mkdir -p $bin                                                                                                             
  96       substituteInPlace $out/bin/c_rehash --replace ${buildPackages.perl} ${perl}                                               
  97       mv $out/bin $bin/                                                                                                         
  98                                                                                                                                 
  99       mkdir $dev                                                                                                                
 100       mv $out/include $dev/                                                                                                     
 101                                                                                                                                 
 102       # remove dependency on Perl at runtime                                                                                    
 103       rm -r $out/etc/ssl/misc                                                                                                   
 104                                                                                                                                 
 105       rmdir $out/etc/ssl/{certs,private}                                                                                        
 106     '';
```

Seems to work for me. Added substituteInPlace line 96. @goertzenator
