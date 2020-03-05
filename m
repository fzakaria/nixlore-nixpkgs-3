From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hg-evolve: enable doCheck
Date: Thu, 05 Mar 2020 08:32:43 +0000
Message-ID: <81320.c595096303@nixpkgs.nixlore.dev>
In-Reply-To: <81320@nixpkgs.nixlore.dev>
References: <81320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81320#issuecomment-595096303
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, it builds fine but I see this in build output:
```
warning: no previously-included files found matching 'contrib'                                                                                                                                                       
warning: no previously-included files found matching '.hg-format-source'                                                                                                                                             
warning: no previously-included files matching '*' found under directory 'contrib'                                                                                                                                   
warning: no previously-included files found matching 'hgext3rd/evolve/hack'                                                                                                                                          
warning: no previously-included files found matching '.gitlab-ci.yml'                                                                                                                                                
warning: no previously-included files matching '*' found under directory 'hgext3rd/evolve/hack'                                                                                                                      
warning: no previously-included files found matching 'Makefile'                                                                                                                                                      
warning: no previously-included files found matching 'tests/test-inhibit.t'                                                                                                                                          
warning: no previously-included files found matching 'docs/tutorial/.netlify'                                                                                                                                        
no previously-included directories found matching 'debian'                                                                                                                                                           
writing manifest file 'hg_evolve.egg-info/SOURCES.txt'                                                                                                                                                               
running build_ext                                                                                                                                                                                                    

----------------------------------------------------------------------                                                                                                                                               
Ran 0 tests in 0.000s                                                                                                                                                                                                
                                                                                                                                                                                                                     
OK                                                                                                                                                                                                                   
Finished executing setuptoolsCheckPhase
```
I assume it doesn't run tests...
