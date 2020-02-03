From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Mon, 03 Feb 2020 12:53:17 +0000
Message-ID: <79068.c581399903@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581399903
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, this seems to work:
```nix
let
  dataZip = if fullGame then requireFile {                                                                                                   
    # the data file for the full game                                                                                                        
    name = "data.zip";                                                                                                                       
    sha256 = "1q2pzscrglmwfgdl8yj300wymwskh51iq66l4xcd0qk0q3g3rbkg";                                                                         
    message = ''                                                                                                                             
      In order to install VVVVVV, you must first download the game's                                                                         
      data file (data.zip) as it is not released freely.                                                                                     
      Once you have downloaded the file, place it in your current                                                                            
      directory, use the following command and re-run the installation:                                                                      
      nix-prefetch-url file://\$PWD/data.zip                                                                                                 
    '';                                                                                                                                      
  } else fetchurl {                                                                                                                          
    # the data file for the free Make and Play edition                                                                                       
    url = https://thelettervsixtim.es/makeandplay/data.zip;                                                                                  
    sha256 = "0vnb4zyzp8jpayxrgs6mw98wxpcpqdcfx04j1g5s0hm378xwmxm6";                                                                         
    postFetch = "echo nixpkgs | ${zip}/bin/zip -z $out";                                                                                     
  };                                                                                                                                         
```
