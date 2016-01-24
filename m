From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idea: fix problems with openjdk8
Date: Sun, 24 Jan 2016 09:29:58 +0000
Message-ID: <12568.c174271829@nixpkgs.nixlore.dev>
In-Reply-To: <12568@nixpkgs.nixlore.dev>
References: <12568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12568#issuecomment-174271829
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jgeerds Well, for idea, this was fixed in 15.0.2. I was just lazy and didn't check the current version in master before making the oraclejdk restriction, i.e. made the wrongful assumption that the initial issue reported was in fact on HEAD and that JetBrains still hadn't addressed it. I'm pretty time constrained and haven't had the time to change back.
@gebner Very good and thank you for the openjdk fix and settting back idea to openjdk by default! Also you can pass any jdk to the derivation using override, it is just a matter of convenience. The following snippet would: 
1. Create a nixpkgs fetcher.
2. Bind openjdk8 to the oraclejdk8 attribute for the current master and bind this overridden derivation to a pkg attr.
3. For comparison we fetch the nixpkgs version that contains the 15.0.1 version and bind its idea.idea-community attribute to a local one.

```
pkgs: {
   packageOverrides = self : with self; let
     fetchNixPkgs = { rev, sha256 }:fetchFromGitHub {                                                         
       inherit sha256 rev;                                                                                    
       owner = "NixOS";                                                                                       
       repo = "nixpkgs-channels";                                                                             
     };
     idea1501Pkgs = import (fetchNixPkgs {                                                                    
        rev = "33eccdc77664bac127555cce14e53a8d41f630b6";                                                     
        sha256 = "1hpcqvhani97kakqaq5l5dhw23gwncjxsnfqlfzmg4r5n76llm29";                                      
     });  
  in {
     ideaBORK = (idea1501Pkgs {}).idea.idea-community;
     ideaOJDK = idea.idea-community.override {                                        
        oraclejdk8 = jdk;                                                                                     
     };
  };
} 
```
