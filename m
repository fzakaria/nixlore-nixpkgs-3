From: "unixbhaskar" <unixbhaskar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Why testing kernel always get compiled??? I don't need it.
Date: Mon, 10 Sep 2018 07:20:26 +0000
Message-ID: <46466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46466
X-GitHub-Login: unixbhaskar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While updating the system.


### Steps to reproduce

this is what basically I run a script 

`
nix-channel --update

printf "\n\n\n${Bright}${Blue} Updating/Upgrading the environment${NOCOLOR} .....\n\n\n"                                              
                                                                                                                                      
nix-env -u                                                                                                                            
                                                                                                                                  
                                                                                                                                    
                                                                                                                                      
printf "\n\n\\n${Bright}${Yellow}Okay...lets rebuild the system... and switch to it!${NOCOLOR}\n\n\n"                                 
                                                                                                                                      
nixos-rebuild switch  --upgrade                                                                                                       
                                                                                                                                      
                                                                                                                                      
printf "\n\n\n\n${Bright}${Cyan} Cleaning out the garbages from the system${NOCOLOR} ....\n\n\n"                                      

nix-collect-garbage -d

`

## Technical details
Well, every time I tried to update the system it brings down the RC kernel and build it, but left a stable kernel in the EFI dir! I am probably missing the essence of NixOS...please shed some light.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
`
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (20.33 MiB download, 219.14 MiB unpacked):
  /nix/store/63j8mi5vjyxfc89rhjknwxaxqg3a2sx2-paxctl-0.9
  /nix/store/6yz7851vibc1xjxpiyfzqqi2ksbv6qah-binutils-wrapper-2.30
  /nix/store/bqp3d4yhpx6h60fv8jww5id0nkm44034-patchelf-0.9
  /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30
  /nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux
  /nix/store/iw94llkj05wgaz268mlzvgx8jkbi1ss0-gcc-wrapper-7.3.0
  /nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev
  /nix/store/ql3azyviwyc6w73h6prk1j2945skfapf-gnumake-4.2.1
  /nix/store/ynb9h0q59ykdpmsn5m2qrkmnq1p683wr-expand-response-params
copying path '/nix/store/kic17fw8wil74k04kzh3dha43izrr9j3-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ynb9h0q59ykdpmsn5m2qrkmnq1p683wr-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/bqp3d4yhpx6h60fv8jww5id0nkm44034-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/ql3azyviwyc6w73h6prk1j2945skfapf-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/63j8mi5vjyxfc89rhjknwxaxqg3a2sx2-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6yz7851vibc1xjxpiyfzqqi2ksbv6qah-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/iw94llkj05wgaz268mlzvgx8jkbi1ss0-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/i6vl5lwlz5jbkg4r6p340dwmj6fha3xq-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.6, NixOS, 19.03pre151875.7c1b85cf6de (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.03-18.03.133192.45f52f765cd, nixpkgs-19.03pre151875.7c1b85cf6de"`
 - channels(bhaskar): `""`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46466
