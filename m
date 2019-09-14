From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ape: 6.7-131003 -> 2019-08-10
Date: Sat, 14 Sep 2019 12:29:33 +0000
Message-ID: <68790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68790
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Wouldn't build anymore.

###### Things done

Tested with:
```
> ./result/bin/ape -text "John waits." -cdrsxml -csyntax                                     
<?xml version="1.0" encoding="UTF-8"?>                                                       
                                                                                             
<apeResult>                                                                                  
  <duration tokenizer="0.000" parser="0.001" refres="0.000"/>                                
  <syntax>[[specification,[s,[np,[pname,'John']],[vp,[vbar,[vbar,[v,waits]]]]],'.']]</syntax>
  <drsxml>&lt;?xml version="1.0" encoding="UTF-8"?&gt;                                       
                                                                                             
&lt;DRS domain="A"&gt;                                                                       
  &lt;predicate                                                                              
      ref="A"                                                                                
      verb="wait"                                                                            
      subj="named('John')"                                                                   
      sentid="1"                                                                             
      tokid="2"/&gt;                                                                         
&lt;/DRS&gt;</drsxml>                                                                        
  <messages/>                                                                                
</apeResult>                                                                                 
```
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @yrashk #68361

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68790
base-commit: f3d7447c745113f7f1a8950794b5888cc09758a9
