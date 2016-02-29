From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-plugins: init vimpreviewpandoc with python plugins and bugfixes
Date: Mon, 29 Feb 2016 19:06:57 +0000
Message-ID: <13575.c190337596@nixpkgs.nixlore.dev>
In-Reply-To: <13575@nixpkgs.nixlore.dev>
References: <13575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13575#issuecomment-190337596
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent commit that adds `/bin/python2` in the neovim environment fixes the initial issue.
The next in line is:
```
"README.md" 14L, 166C                                                                                                                                                                                                                          
Error detected while processing function youcompleteme#Enable..<SNR>125_SetUpPython:                                                                                                                                                           
line   33:                                                                                                                                                                                                                                     
Exception in thread Thread-1:                                                                                                                                                                                                                  
Traceback (most recent call last):                                                                                                                                                                                                             
  File "/nix/store/8plfkp8ymrhp7din0l74vgfjnilx7z7w-python-2.7.11-env/lib/python2.7/threading.py", line 801, in __bootstrap_inner                                                                                                              
    self.run()                                                                                                                                                                                                                                 
  File "<string>", line 198, in run                                                                                                                                                                                                            
  File "<string>", line 182, in pandoc                                                                                                                                                                                                         
  File "/nix/store/nhgpxajqr5ldfvbcp495cyzp00x4zy43-neovim-0.1.2/share/nvim/runtime/autoload/provider/script_host.py", line 160, in write                                                                                                      
    self.redirect_handler(data)                                                                                                                                                                                                                
  File "/nix/store/nhgpxajqr5ldfvbcp495cyzp00x4zy43-neovim-0.1.2/share/nvim/runtime/autoload/provider/script_host.py", line 58, in <lambda>                                                                                                    
    sys.stderr = RedirectStream(lambda data: nvim.err_write(data))                                                                                                                                                                             
  File "/nix/store/8plfkp8ymrhp7din0l74vgfjnilx7z7w-python-2.7.11-env/lib/python2.7/site-packages/neovim/api/nvim.py", line 212, in err_write                                                                                                  
    return self._session.request('vim_err_write', msg)                                                                                                                                                                                         
  File "/nix/store/8plfkp8ymrhp7din0l74vgfjnilx7z7w-python-2.7.11-env/lib/python2.7/site-packages/neovim/api/common.py", line 230, in request                                                                                                  
    return walk(self._in, self._session.request(name, *args, **kwargs),                                                                                                                                                                        
  File "/nix/store/8plfkp8ymrhp7din0l74vgfjnilx7z7w-python-2.7.11-env/lib/python2.7/site-packages/neovim/msgpack_rpc/session.py", line 81, in request                                                                                          
    v = self._yielding_request(method, args)                                                                                                                                                                                                   
  File "/nix/store/8plfkp8ymrhp7din0l74vgfjnilx7z7w-python-2.7.11-env/lib/python2.7/site-packages/neovim/msgpack_rpc/session.py", line 146, in _yielding_request                                                                               
    return parent.switch()                                                                                                                                                                                                                     
AttributeError: 'NoneType' object has no attribute 'switch'
```
It's not obvious to me why this happens
