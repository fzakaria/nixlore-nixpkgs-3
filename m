From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Tue, 19 Dec 2017 09:52:52 +0000
Message-ID: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the `turtle` library together with `text`, it seems like there is a problem.  It seems like both are version 1.2.2.2 but they have different hashes.

This is the error message from `ghci`:
```
<interactive>:1:20: error:                                                                                                                                                                                         
    • Couldn't match expected type ‘Data.Text.Internal.Text’                                                                                                                                                       
                  with actual type ‘Turtle.Format.Format                                                                                                                                                           
                                      text-1.2.2.2@text-1.2.2.2-1cn50juu89QSL9QkUVcRY:Data.Text.Internal.Text                                                                                                      
                                      r0                                                                                                                                                                           
                                    -> r0’                                                                                                                                                                         
    • Probable cause: ‘Turtle.Format.format’ is applied to too few arguments                                                                                                                                       
      In the second argument of ‘($)’, namely ‘Turtle.Format.format’                                                                                                                                               
      In the expression:                                                                                                                                                                                           
        text-1.2.2.2@text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh:Data.Text.Show.unpack                                                                                                                                     
        $ Turtle.Format.format                                                                                                                                                                                     
      In an equation for ‘it’:                                                                                                                                                                                     
          it                                                                                                                                                                                                       
            = text-1.2.2.2@text-1.2.2.2-KC7dWoG09dA1F6jKj5GSqh:Data.Text.Show.unpack                                                                                                                               
              $ Turtle.Format.format
```
### Steps to reproduce
```
echo "Data.Text.unpack $ Turtle.format \"foo\"" | nix-shell --pure -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz -p 'ghc.withPackages (p: with p; [ text turtle ])' --command "ghci -XOverloadedStrings"
```
## Technical details
```
 - system: `"x86_64-linux"`                                                                                                                                                                                        
 - host os: `Linux 4.9.66, NixOS, 18.03pre122666.afe9649210c (Impala)`                                                                                                                                             
 - multi-user?: `yes`                                                                                                                                                                                              
 - sandbox: `no`                                                                                                                                                                                                   
 - version: `nix-env (Nix) 1.11.16`                                                                                                                                                                                
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32837
