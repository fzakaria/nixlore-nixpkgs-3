From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Fri, 20 Dec 2019 18:21:11 +0000
Message-ID: <75888.c568034271@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-568034271
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the second `tar` command, I think if we can not need to reference `/nix/store` that will get us what we need. 

I've been experimenting with this combination of tar commands

```
mkdir -p nix/store                                                                                                                                             
tar -cf "$layerPath/layer.tar"  \                                                                                                                              
    --mtime="@$SOURCE_DATE_EPOCH" \                                                                                                                            
    --owner=0 --group=0 \                                                                                                                                      
    --transform='s,nix,/nix,' \                                                                                                                                
    nix                                                                                                                                                        
                                                                                                                                                               
n=$(basename "$@")                                                                                                                                       
tar -C /nix/store -rpf "$layerPath/layer.tar" \                                                                                                                
    --hard-dereference --sort=name \                                                                                                                           
    --mtime="@$SOURCE_DATE_EPOCH" \                                                                                                                            
    --owner=0 --group=0 \                                                                                                                                      
    --transform="s,$n,/nix/store/$n," \                                                                                                                        
    "$n"                                                                                                                                                       
```

The first is as you suggested. The second does the packing from `/nix/store`. We use `basename` to get the subpath, and use the transform to prepend `/nix/store/` to each of the paths in the archive. This way `tar` isn't trying to monitor everything in `/nix/store` and will only care about our specific path.

I'll update my PR with that approach.
