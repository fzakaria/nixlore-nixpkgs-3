From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Filezilla fails to build on Nixos Unstable
Date: Thu, 28 Feb 2019 05:37:15 +0000
Message-ID: <56505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56505
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wanted to update my notebook to latest nixos-unstable and it fails building filezilla.

### Steps to reproduce

- switch to nixos unstable channel: `nix-channel --add https://nixos.org/channels/nixos-unstable nixos`
- add `filezilla` to your configuration.nix as package to be installed
- rebuild `nixos-rebuild boot --upgrade`

```
checking for cppunit >= 1.13.0... no                                                                                                           
building '/nix/store/g8x7gfiknk9sn4fwpg686nsck1273kml-unit-systemd-user-sessions.service.drv'...                                               
checking for nettle >= 3.1... yes                                                                                                              
checking for hogweed >= 3.1... yes                                                                                                             
checking for gnutls >= 3.4.15... yes                                                                                                           
building '/nix/store/ry1wys1whlarpz91p5blyf0wynfay221-unit-tor-init.service.drv'...                                                            
checking pugixml.hpp usability... no                                                                                                           
checking pugixml.hpp presence... no                                                                                                            
checking for pugixml.hpp... no                                                                                                                 
configure: error: pugixml.hpp not found. If you do not have pugixml installed as system library, you can use the copy of pugixml distributed wi
th FileZilla by passing --with-pugixml=builtin as argument to configure.                                                                       
building '/nix/store/65p1272jxmj2ms1r8d3rzhjgzdcpgmv2-unit-tor.service.drv'...                                                                 
building '/nix/store/h9in5aa9ybcb67ij1n3vbzvwib5qa2kv-unit-update-locatedb.service.drv'...                                                     
builder for '/nix/store/83h8x0agxmg3hwv21d1ww5r3ldvspc4j-filezilla-3.31.0.drv' failed with exit code 1                                         
cannot build derivation '/nix/store/rni6day7mib6sq7h604v173vb6pdlxm3-system-path.drv': 1 dependencies couldn't be built 
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`                                                                                                                                                                                             
 - host os: `Linux 4.14.101, NixOS, 19.03.git.b1ac25e (Koi)`                                                                                                                                                            
 - multi-user?: `yes`                                                                                                                                                                                                   
 - sandbox: `yes`                                                                                                                                                                                                       
 - version: `nix-env (Nix) 2.2`                                                                                                                                                                                         
 - channels(hyper): `"nixos-19.09pre170705.1233c8d9e9b"`                                                                                                                                                                
 - channels(root): `"nixos-19.09pre170705.1233c8d9e9b"`                                                                                                                                                                 
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56505
