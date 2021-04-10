From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sat, 10 Apr 2021 20:55:19 +0000
Message-ID: <38509.c817200996@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817200996
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building containers in containers stil worked at least with 20.03.

@Patryk27 @flokli https://github.com/NixOS/nixpkgs/commit/336ef2de99197dd9c07b302685dc9e6282fa5b55#diff-9f35243fa1e67cb77387bca245d3bc5011b08ed64326772fb9190a35df438cabR275 breaks building containers in containers (with extra-container at least) because the kernelPackages attribute doesn't exist:
```
$extra-container create container.nix --start --build-args --show-trace                                                                                                                                                  
Building containers...                                                                                                                                                                                                                        
error: while evaluating the attribute 'sources' of the derivation 'etc' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:12:5:                                                                          
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix:20:20, called from undefined position:
while evaluating the attribute 'source' at undefined position:                                                         
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:    
while evaluating the option `environment.etc.containers/dnsmasq.conf.source':                                          
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:9:   
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:648:7:   
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:17:
while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/system/etc/etc.nix':
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:536:137:
while evaluating the attribute 'condition' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:691:14:
while evaluating the attribute 'text' at undefined position:                                                           
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:
while evaluating the option `environment.etc.containers/dnsmasq.conf.text':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:9:                                                                                                                          
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:648:7:                                                                                                                          
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:17:
while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/nixos-containers.nix':
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:536:137:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:390:44:
while evaluating the attribute 'path' at undefined position:                                                                                                                                                                                  
while evaluating 'g' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:294:19, called from undefined position:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:139:72, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/attrsets.nix:297:20:
while evaluating the attribute 'value' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:523:9:
while evaluating the option `containers.dnsmasq.path':
while evaluating the attribute 'mergedValue' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:555:5:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:549:9:
while evaluating the attribute 'values' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:648:7:
while evaluating anonymous function at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:28, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:535:17:
while evaluating definitions from `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/nixos-containers.nix':                                            
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:536:137:
while evaluating 'dischargeProperties' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:607:25, called from /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:613:11:
while evaluating the attribute 'content' at /nix/var/nix/profiles/per-user/root/channels/nixos/lib/modules.nix:691:14:
while evaluating the attribute 'config.system.build.toplevel' at /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/nixos/modules/system/activation/top-level.nix:294:5:
while evaluating 'foldr' at /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/lib/lists.nix:52:20, called from /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/nixos/modul
es/system/activation/top-level.nix:129:12:                                                                             
while evaluating 'fold'' at /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/lib/lists.nix:55:15, called from /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/lib/lists.n
ix:59:8:                                                   
while evaluating anonymous function at /nix/store/4nnwdin1z6qai7rshidrk584p476rng3-nixos-21.05pre281538.9e377a6ce42/nixos/nixos/modules/system/activation/top-level.nix:122:50, called from undefined position:
while evaluating the attribute 'assertion' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/nixos-containers.nix:484:31:
while evaluating the attribute 'boot.kernelPackages.kernel.version' at undefined position:
attribute 'kernelPackages' missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/virtualisation/nixos-containers.nix:275:19
```
`nix repl` tab completes the following in a normal environment:
```
> x = import /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/lib/eval-config.nix {modules = [(import /etc/nixos/configuration.nix)]; }
nix-repl> x.config.boot.kernel
x.config.boot.kernel          x.config.boot.kernelModules   x.config.boot.kernelPackages  x.config.boot.kernelParams    x.config.boot.kernelPatches
```
and the following in a container:
```
> x = import /nix/store/8kigqgbq0xfzac8m0lnqjnmf2rnnqmj3-extra-container-0.6/bin/../share/extra-container/eval-config.nix <nixpkgs/nixos> ./container.nix 
nix-repl> x.config.boot.kernel
x.config.boot.kernel         x.config.boot.kernelModules  x.config.boot.kernelParams
```
**EDIT:** Part of what seems to be happening is also that `x.config.containers.mycontainer.config.boot.kernelPackages` does exist but `x.config.boot.kernelPackages` does not.
