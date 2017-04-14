From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing man pages for packages with multiple outputs
Date: Fri, 14 Apr 2017 07:46:03 +0000
Message-ID: <24717.c294109450@nixpkgs.nixlore.dev>
In-Reply-To: <24717@nixpkgs.nixlore.dev>
References: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717#issuecomment-294109450
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I noticed the problem when 17.03 was released, currently I worked around the issue by adding an overlay to include the man pages.
`.config/nixpkgs/overlays/default.nix`:
```
self: super:                                                                                                                                                                    
{                                                                                                                                                                               
  # add man to the outputs to install for nix                                                                                                                                   
  nix = super.nix.overrideAttrs (oldAttrs: {                                                                                                                                    
     meta = oldAttrs.meta // {                                                                                                                                                  
       outputsToInstall = [ "out" "man" ];                                                                                                                                      
     };                                                                                                                                                                         
  });                                                                                                                                                                           
}  
```
