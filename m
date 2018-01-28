From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv fixupPhase breaks packages for which $out isn't a directory
Date: Sun, 28 Jan 2018 21:06:40 +0000
Message-ID: <34366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34366
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In rebasing my NIxOS cross-compilation work I've encountered a bit of an issue which must have been introduced sometime between November and today. `pkgs/stdenv/generic/setup.sh` has the following,
```bash
     local propagatedInputsIndex                                                                                                                                                                                   
     for propagatedInputsIndex in "${!flatVars[@]}"; do                                                                                                                                                            
         local propagatedInputsSlice="${flatVars[$propagatedInputsIndex]}[@]"                                                                                                                                      
         local propagatedInputsFile="${flatFiles[$propagatedInputsIndex]}"                                                                                                                                         
                                                                                                                                                                                                                   
         [[ "${!propagatedInputsSlice}" ]] || continue                                                                                                                                                             
                                                                                                                                                                                                                   
         mkdir -p "${!outputDev}/nix-support"                                                                                                                                                                      
         # shellcheck disable=SC2086                                                                                                                                                                               
         printWords ${!propagatedInputsSlice} > "${!outputDev}/nix-support/$propagatedInputsFile"                                                                                                                  
     done                                                                                                                                                                                                          
                                                                                                                                                                                                                   
                                                                                                                                                                                                                   
     if [ -n "${setupHook:-}" -a -d "${!outputDev}" ]; then                                                                                                                                                        
         mkdir -p "${!outputDev}/nix-support"                                                                                                                                                                      
         substituteAll "$setupHook" "${!outputDev}/nix-support/setup-hook"                                                                                                                                         
     fi                                                                                                                                                                                                            
                                                                                                                                                                                                                   
     # Propagate user-env packages into the output with binaries, TODO?                                                                                                                                            
                                                                                                                                                                                                                   
     if [ -n "${propagatedUserEnvPkgs:-}" -a -d "${!outputDev}" ]; then                                                                                                                                            
         mkdir -p "${!outputBin}/nix-support"                                                                                                                                                                      
         # shellcheck disable=SC2086                                                                                                                                                                               
         printWords $propagatedUserEnvPkgs > "${!outputBin}/nix-support/propagated-user-env-packages"                                                                                                              
     fi                                                                                                                                                                                                            
                            
```

Here we appear to assume that `outputBin` and `outputDev` are both directories. However, this isn't always the case: for instance, the `linux-config` derivation defined by `pkgs/os-specific/linux/kernel/generic.nix` fails with the following under cross-compilation (having added a `set -x` to the end of `installPhase` to trace execution),
```
++ flatVars=(depsBuildBuildPropagated propagatedNativeBuildInputs depsBuildTargetPropagated depsHostHostPropagated propagatedBuildInputs depsTargetTargetPropagated)                                               
++ declare -ra flatVars                                                                                                                                                                                            
++ flatFiles=("${propagatedBuildDepFiles[@]}" "${propagatedHostDepFiles[@]}" "${propagatedTargetDepFiles[@]}")                                                                                                     
++ declare -ra flatFiles                                                                                                                                                                                           
++ local propagatedInputsIndex                                                                                                                                                                                     
++ for propagatedInputsIndex in "${!flatVars[@]}"                                                                                                                                                                  
++ local 'propagatedInputsSlice=depsBuildBuildPropagated[@]'                                                                                                                                                       
++ local propagatedInputsFile=propagated-build-build-deps                                                                                                                                                          
++ [[ -n '' ]]                                                                                                                                                                                                     
++ continue                                                                                                                                                                                                        
++ for propagatedInputsIndex in "${!flatVars[@]}"                                                                                                                                                                  
++ local 'propagatedInputsSlice=propagatedNativeBuildInputs[@]'                                                                                                                                                    
++ local propagatedInputsFile=propagated-native-build-inputs                                                                                                                                                       
++ [[ -n '' ]]                                                                                                                                                                                                     
++ continue                                                                                                                                                                                                        
++ for propagatedInputsIndex in "${!flatVars[@]}"                                                                                                                                                                  
++ local 'propagatedInputsSlice=depsBuildTargetPropagated[@]'                                                                                                                                                      
++ local propagatedInputsFile=propagated-build-target-deps                                                                                                                                                         
++ [[ -n '' ]]                                                                                                                                                                                                     
++ continue                                                                                                                                                                                                        
++ for propagatedInputsIndex in "${!flatVars[@]}"                                                                                                                                                                  
++ local 'propagatedInputsSlice=depsHostHostPropagated[@]'                                                                                                                                                         
++ local propagatedInputsFile=propagated-host-host-deps                                                                                                                                                            
++ [[ -n '' ]]                                                                                                                                                                                                     
++ continue                                                                                                                                                                                                        
++ for propagatedInputsIndex in "${!flatVars[@]}"                                                                                                                                                                  
++ local 'propagatedInputsSlice=propagatedBuildInputs[@]'                                                                                                                                                          
++ local propagatedInputsFile=propagated-build-inputs                                                                                                                                                              
++ [[ -n /nix/store/sqiflknbarqvkqsvjkrcr421rqdgvavl-gcc-wrapper-6.4.0 ]]                                                                                                                                          
++ mkdir -p /nix/store/6w4jb2g5amdj9g1w36hzj8cmi8xbc4dx-linux-config-4.9-armv7l-unknown-linux-gnueabihf/nix-support                                                                                                
mkdir: cannot create directory '/nix/store/6w4jb2g5amdj9g1w36hzj8cmi8xbc4dx-linux-config-4.9-armv7l-unknown-linux-gnueabihf': Not a directory                                  
```
Ccing @Ericson2314 as this is triggered by cross-compilation and believe the `gcc-wrapper` hook is the cause.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34366
