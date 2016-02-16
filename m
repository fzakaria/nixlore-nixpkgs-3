From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: neomake plugin not building
Date: Tue, 16 Feb 2016 20:31:28 +0000
Message-ID: <13044.c184864148@nixpkgs.nixlore.dev>
In-Reply-To: <13044@nixpkgs.nixlore.dev>
References: <13044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13044#issuecomment-184864148
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrrm, the latest neomake works:

```
neomakeCustom = buildVimPluginFrom2Nix {
  name = "neomake";
  src = fetchgit {
    url = "git://github.com/benekastah/neomake";
    rev = "e3f6fc538cecf478f826df58314a94b2da936b9f";
    sha256 = "0wzh7gf9iqa7vdh2j1h1lwjl05xz4r2ci9zz5b78bkwn02pigh29";
  };
  dependencies = [];
};
```

The above was made manually though. I can't build it automatically though using the suggested method (https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vim-plugins/vim-utils.nix) When I attempt to do so I get this error (after `:source`ing my temp file from a `vim-scripts` file containing the one line `"neomake"`):

```
failed : neomake repository neomake unkown!                                                             
neomake                                                                                                 
{'neomake': 'repository neomake unkown!'}                                                               
Error detected while processing function nix#ExportPluginsForNix:                                       
line   59:                                                                                              
E716: Key not present in Dictionary: neomake                                                            
E116: Invalid arguments for function split(cache[k].derivation,"\n"))                                   
E116: Invalid arguments for function append                                                             
Press ENTER or type command to continue                                                                 
```
