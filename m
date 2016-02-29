From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim-plugins: init vimpreviewpandoc with python plugins and bugfixes
Date: Mon, 29 Feb 2016 18:01:58 +0000
Message-ID: <13575.c190312430@nixpkgs.nixlore.dev>
In-Reply-To: <13575@nixpkgs.nixlore.dev>
References: <13575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13575#issuecomment-190312430
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently stuck at getting the plugin working with neovim. When a MD file is opened, the following error occurs:
```
Error detected while processing /nix/store/h9mbywpsay03099n6rxyyfzgi6q2lsb5-vimplugin-youcompleteme-2016-01-20/share/vim-plugins/youcompleteme/autoload/youcompleteme.vim:                                                                     
line  716:                                                                                                                                                                                                                                     
Traceback (most recent call last):                                                                                                                                                                                                             
  File "/nix/store/cgfdf69qp432b2ax3nnzcjksdmwr5g2j-vimplugin-vimpreviewpandoc-2015-07-19/share/vim-plugins/vimpreviewpandoc/plugin/graphviz.py", line 12, in <module>                                                                         
    from pandocfilters import toJSONFilter, Str, Para, Image                                                                                                                                                                                   
ImportError: No module named pandocfilters                                                                                                                                                                                                     
pandoc: Error running filter /nix/store/cgfdf69qp432b2ax3nnzcjksdmwr5g2j-vimplugin-vimpreviewpandoc-2015-07-19/share/vim-plugins/vimpreviewpandoc/plugin/graphviz.py                                                                           
Filter returned error status 1 
```
This suggests that the plugin doesn't use the python that's provided for/by neovim.

I've added the following to my neovim expressions:
```
+ 166       extraPythonPackages = with pkgs.pythonPackages; [                                                                                  
+ 167         pandocfilters                                                                                                                    
+ 168         htmltreediff                                                                                                                     
+ 169         html5lib                                                                                                                         
+ 170       ]; 
```
The python module _pandocfilters_ is available to neovim's python interpreter:
```
$ nvim-python -c 'import pandocfilters'; echo $?
0
```
