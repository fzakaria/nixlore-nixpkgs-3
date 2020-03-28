From: "TannerYoung" <TannerYoung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add hunter (file manager) package
Date: Sat, 28 Mar 2020 01:01:16 +0000
Message-ID: <83554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83554
X-GitHub-Login: TannerYoung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
"The fastest file manager in the galaxy!" - aka the ranger file manager rewritten async in rust.

**Metadata**

* homepage URL: https://github.com/rabite0/hunter
* source URL: https://github.com/rabite0/hunter
* license: wtfpl
* platforms: unix


**Possible Package Definition**
```
{ stdenv, rustPlatform, fetchFromGitHub, IOKit }:                                                                                             
                                                                                                                                              
assert stdenv.isDarwin -> IOKit != null;                                                                                                      
                                                                                                                                              
rustPlatform.buildRustPackage rec {                                                                                                           
  pname = "hunter-filemanager";                                                                                                               
  version = "1.3.5";                                                                                                                          
                                                                                                                                              
  src = fetchFromGitHub {                                                                                                                     
    owner = "rabite0";                                                                                                                        
    repo = "hunter";                                                                                                                          
    rev = version;                                                                                                                            
    sha256 = "7583e0a16e541a72cd87020414cdc53eddc958f6";                                                                                      
  };                                                                                                                                          
                                                                                                                                              
  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ IOKit ];                                                                               
                                                                                                                                              
  cargoSha256 = "0wmlmkq4y2923i5kjhprw2hd2v5qls49ncs6h8g9rdlmwd7qdl86";                                                                       
                                                                                                                                              
  meta = with stdenv.lib; {                                                                                                                   
    description = "The fastest file manager in the galaxy!";                                                                                  
    homepage = https://github.com/rabite0/hunter;                                                                                             
    license = licenses.wtfpl;                                                                                                                 
    maintainers = ???                                                                                                                         
    platforms = platforms.unix;                                                                                                               
  };                                                                                                                                          
}  
```

Sorry I can't create a PR myself - I do not have permission from my employer to contribute to open source code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83554
