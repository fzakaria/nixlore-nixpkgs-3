From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a derefPath function that copies a path to the store
Date: Thu, 10 May 2018 17:51:19 +0000
Message-ID: <37730.c388131435@nixpkgs.nixlore.dev>
In-Reply-To: <37730@nixpkgs.nixlore.dev>
References: <37730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37730#issuecomment-388131435
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble composing this with `sourceFilesBySuffix`:
```nix
if lib.inNixShell                                                                
    then null                                                                        
    else lib.flip lib.sourceFilesBySuffices tex_exts (derefPath {                    
      name = "${name}-src";                                                          
      src  =  ./.;                                                                   
    });
```
yields
```
string '/nix/store/2vlz4rdfjmd0amjvic8g1msdsyyqw128-thesis-src' cannot refer to other paths, at /nix/store/xcxw5jil05wn652fp2c2g7na1zcbjkpd-source/lib/sources.nix:45:17
```
Any tips? Am I doing this wrong, or is there a way to improve the compositionality of this function?

Also, some documentation might be good!

EDIT: I can confirm that this does work well for its intended purpose. Thank you for sharing!

EDIT 2: There's actually one other small issue: when the content backing the symlink is updated, Nix doesn't notice and rebuild `src`.
