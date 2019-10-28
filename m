From: "username1001101" <username1001101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git Master: CherryPy fails to build
Date: Mon, 28 Oct 2019 10:17:30 +0000
Message-ID: <72154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72154
X-GitHub-Login: username1001101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On latest git master, CherryPy fails to build

**To Reproduce**

```
running egg_info                                                                                                                                                                                                                             
writing Flask_Cors.egg-info/PKG-INFO                                                                                                                                                                                                         
writing dependency_links to Flask_Cors.egg-info/dependency_links.txt                                                                                                                                                                         
writing requirements to Flask_Cors.egg-info/requires.txt                                                                                                                                                                                     
writing top-level names to Flask_Cors.egg-info/top_level.txt                                                                                                                                                                                 
reading manifest file 'Flask_Cors.egg-info/SOURCES.txt'                                                                                                                                                                                      
reading manifest template 'MANIFEST.in'                                                                                                                                                                                                      
no previously-included directories found matching 'docs/_build'                                                                                                                                                                              
writing manifest file 'Flask_Cors.egg-info/SOURCES.txt'                                                                                                                                                                                      
running build_ext                                                                                                                                                                                                                            
pythonRemoveBinBytecodePhase                                                                                                                                                                                                                 
pythonImportsCheckPhase                                                                                                                                                                                                                      
Executing pythonImportsCheckPhase                                                                                                                                                                                                            
setuptoolsCheckPhase                                                                                                                                                                                                                         
Executing setuptoolsCheckPhase                                                                                                                                                                                                               
Processing ./CherryPy-18.1.2-py2.py3-none-any.whl                                                                                                                                                                                            
libtoolize... using libtoolize                                                                                                                                                                                                               
Requirement already satisfied: cheroot>=6.2.4 in /nix/store/p21q3qia97vqddrilmkxipkkw7mlddli-python3.7-cheroot-8.2.1/lib/python3.7/site-packages (from CherryPy==18.1.2) (8.2.1)                                                             
Requirement already satisfied: more-itertools in /nix/store/b87s2mi4h3db15x669w86ji9byy7k7qr-python3.7-more-itertools-7.2.0/lib/python3.7/site-packages (from CherryPy==18.1.2) (7.2.0)                                                      
Requirement already satisfied: zc.lockfile in /nix/store/qbyskz0vndjxdl3qsg3glkf06ppd9n2l-python3.7-zc.lockfile-2.0/lib/python3.7/site-packages (from CherryPy==18.1.2) (2.0)                                                                
Requirement already satisfied: portend>=2.1.1 in /nix/store/x7lq20i5wkc6gcwnhqs954yv9x9pwv5c-python3.7-portend-2.5/lib/python3.7/site-packages (from CherryPy==18.1.2) (2.5)                                                                 
Requirement already satisfied: jaraco.functools in /nix/store/ljcqwrzvb7gj8yi6gh99j145vrqc8051-python3.7-jaraco.functools-2.0/lib/python3.7/site-packages (from cheroot>=6.2.4->CherryPy==18.1.2) (2.0)                                      
running test                                                                                                                                                                                                                                 
running egg_info                                                                                                                                                                                                                             
writing dogpile.cache.egg-info/PKG-INFO                                                                                                                                                                                                      
writing dependency_links to dogpile.cache.egg-info/dependency_links.txt                                                                                                                                                                      
writing entry points to dogpile.cache.egg-info/entry_points.txt                                                                                                                                                                              
writing requirements to dogpile.cache.egg-info/requires.txt                                                                                                                                                                                  
writing top-level names to dogpile.cache.egg-info/top_level.txt                                                                                                                                                                              
Requirement already satisfied: six>=1.11.0 in /nix/store/1i37v0b8a6f0pd641piilncn62b5hr3p-python3.7-six-1.12.0/lib/python3.7/site-packages (from cheroot>=6.2.4->CherryPy==18.1.2) (1.12.0)                                                  
reading manifest file 'dogpile.cache.egg-info/SOURCES.txt'                                                                                                                                                                                   
Requirement already satisfied: setuptools in /nix/store/dm5p0lmpj0k9p9xb1z62vzmcsmg12pd6-python3.7-setuptools-41.4.0/lib/python3.7/site-packages (from zc.lockfile->CherryPy==18.1.2) (41.4.0.post20191022)                                  
reading manifest template 'MANIFEST.in'                                                                                                                                                                                                      
Requirement already satisfied: tempora>=1.8 in /nix/store/ix2wzl8ddg1jqi9d8d92vjpwi74jf8m3-python3.7-tempora-1.14.1/lib/python3.7/site-packages (from portend>=2.1.1->CherryPy==18.1.2) (1.14.1)                                             
warning: no files found matching '*.jpg' under directory 'docs'                                                                                                                                                                              
warning: no files found matching '*.sty' under directory 'docs'                                                                                                                                                                              
warning: no files found matching '*.dat' under directory 'tests'                                                                                                                                                                             
warning: no files found matching 'CHANGES*'                                                                                                                                                                                                  
no previously-included directories found matching 'docs/build/output'                                                                                                                                                                        
writing manifest file 'dogpile.cache.egg-info/SOURCES.txt'                                                                                                                                                                                   
Requirement already satisfied: pytz in /nix/store/a2rfh1wi7xlcl5wnv1iyas943ca0s0kz-python3.7-pytz-2019.3/lib/python3.7/site-packages (from tempora>=1.8->portend>=2.1.1->CherryPy==18.1.2) (2019.3)                                          
running build_ext                                                                                                                                                                                                                            
python setup.py test is deprecated by pypa.  Please invoke 'tox' with no arguments for a basic test run.

builder for '/nix/store/wk0wd6v55x1jsmy021fwmdw7xv1zhlbc-python3.7-dogpile.cache-0.8.0.drv' failed with exit code 1                                                                                                                          
cannot build derivation '/nix/store/kcp81c21ws649brx93589lkk5aw14q9m-nox-0.0.6.drv': 1 dependencies couldn't be built                                                                                                                        
building '/nix/store/sb70g53b7bwm9km4f8mmg94b1h0v9ra4-python3.7-html2text-2019.9.26.drv'...                                                                                                                                                  
building '/nix/store/9bxi1p65b28h3yypp555xa704733qbj0-reload-container.drv'...                                                                                                                                                               
building '/nix/store/k4dzihxd4qvq9d9al3vj5zbsgm1ky1rq-remove-references-to.drv'...                                                                                                                                                           
building '/nix/store/8fpqb0gm37l080kcmxy33fi28aszwn3a-rspamd-overrides-extra-config.inc.drv'...                                                                                                                                              
building '/nix/store/c0pvc4252s1866m34rxk5lmk1mlqwlrf-rspamd-overrides-worker-proxy.inc.drv'...                                                                                                                                              
cannot build derivation '/nix/store/3rcxpj396gh7zzwcd1srx8b7mygim91k-system-path.drv': 1 dependencies couldn't be built                                                                                                                      
cannot build derivation '/nix/store/vdyhrwi7kcwm07adwcj7mma6z6yn45l7-nixos-system-servi-20.03.git.acae65d.drv': 1 dependencies couldn't be built
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

root@servi:~/nixos-master# nix run nixpkgs.nix-info -c nix-info -m                                                                                                                                                                           
[8 copied (6.1 MiB), 1.7 MiB DL]
 - system: `"x86_64-linux"`                                                                                                                                                                                                                  
 - host os: `Linux 4.19.79, NixOS, 20.03.git.4b0508a (Markhor)`                                                                                                                                                                              
 - multi-user?: `yes`                                                                                                                                                                                                                        
 - sandbox: `yes`                                                                                                                                                                                                                            
 - version: `nix-env (Nix) 2.3.1`                                                                                                                                                                                                            
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                                                                                                                                             
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72154
