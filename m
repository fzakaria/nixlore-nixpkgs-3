From: "TannerYoung" <TannerYoung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add gmailctl package
Date: Fri, 27 Mar 2020 05:16:44 +0000
Message-ID: <83467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83467
X-GitHub-Login: TannerYoung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Declarative configuration for Gmail filters

**Metadata**

* homepage URL: https://github.com/mbrt/gmailctl
* source URL:https://github.com/mbrt/gmailctl
* license: mit
* platforms: unix

**Package Definition**
```
{ stdenv, buildGoPackage, fetchFromGitHub }:                                          
                                                                                      
buildGoPackage rec {                                                                  
  pname = "gmailctl";                                                                 
  version = "0.6.0";                                                                  
                                                                                      
  goPackagePath = "github.com/mbrt/gmailctl";                                         
                                                                                      
  src = fetchFromGitHub {                                                             
    owner = "mbrt";                                                                   
    repo = pname;                                                                     
    rev = version;                                                                    
    sha256 = "7e9b754f2f2ed5ae5411396e8e13cde70af5cb51";                              
  };                                                                                  
                                                                                      
  meta = with stdenv.lib; {                                                           
    description = "Declarative configuration for Gmail filters";                      
    homepage = https://github.com/mbrt/gmailctl;                                      
    license = licenses.mit;                                                           
    maintainers = [ maintainers.<todo> ];                                    
    platforms = platforms.unix;                                                       
  };                                                                                  
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83467
