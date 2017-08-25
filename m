From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rustc, cargo): (1.17.0, 0.18.0) -> (1.19.0, 0.20.0)
Date: Fri, 25 Aug 2017 08:40:52 +0000
Message-ID: <28459.c324858946@nixpkgs.nixlore.dev>
In-Reply-To: <28459@nixpkgs.nixlore.dev>
References: <28459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28459#issuecomment-324858946
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64 NixOS on my end, Rust and Cargo build just fine but if I try to build ripgrep or other rust packages with it using nix I get the following error:

````
building path(s) ‘/nix/store/ip40a32hp1mx5vd3qi79a13hcphkx0qy-ripgrep-0.6.0’                                                                                             
unpacking sources                                                                                                                                                        
unpacking source archive /nix/store/1s01kdhzmrpa97051k0s7b53230bknk4-ripgrep-0.6.0-src                                                                                   
source root is ripgrep-0.6.0-src                                                                                                                                         
Using cargo deps from /nix/store/9vqyrlz7qji6q9jb07wpbdwdi56vn26f-ripgrep-0.6.0-fetch                                                                                    
Using indexHash '-ba82b75dd6681d6f'                                                                                                                                      
Using rust registry from /nix/store/2chf0n5c4mdb6m82ym7wh1wyqdp8vdgw-rustRegistry-2017-08-24                                                                             
warning: custom registry support via the `registry.index` configuration is being removed, this functionality will not work in the future                                 
error: failed to open: /tmp/nix-build-ripgrep-0.6.0.drv-0/deps/registry/index/-ba82b75dd6681d6f/.cargo-index-lock                                                        
                                                                                                                                                                         
Caused by:                                                                                                                                                               
  Permission denied (os error 13)                                                                                                                                        
builder for ‘/nix/store/w2340z8llwwbf0xm7zrinpij4sh2n36w-ripgrep-0.6.0.drv’ failed with exit code 101                                                                    
error: build of ‘/nix/store/w2340z8llwwbf0xm7zrinpij4sh2n36w-ripgrep-0.6.0.drv’ failed
````
