From: "angrygoats" <angrygoats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OCaml findlib doesn't install topfind
Date: Thu, 09 Jun 2016 08:20:48 +0000
Message-ID: <16085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16085
X-GitHub-Login: angrygoats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that findlib doesn't install topfind even though the package implies it should [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/ocaml/findlib/install_topfind.patch) in this patch. This is a problem, utop with `Core.Std` requires it.
### Steps to reproduce

My nix config is available [here](https://github.com/angrygoats/essentials/blob/master/nix/development/default.nix) for my development software. 

The relevant packages are installed as follows:

```
 ocaml                                        
 ocamlPackages.findlib              
 ocamlPackages.ocaml_lwt       
 ocamlPackages.ocaml_oasis     
 ocamlPackages.utop                 
```

Now create a `.ocamlinit` in your root directory (`~`) and place the following in it:

```
#use "topfind";;
#thread;;
#camlp4o;;
#require "core.top";;
#require "core.syntax";;
```

Now, type `ocaml`. You will be greeted by:

`Cannot find file topfind.`
## Technical details
- System: 16.03.898.3111985 (Emu)
- Nix version:  nix-env (Nix) 1.11.2
- Nixpkgs version: "16.03.898.3111985"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16085
