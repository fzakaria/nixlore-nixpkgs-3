From: "sballert" <sballert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grpc does not produce shared libraries
Date: Tue, 26 Mar 2019 15:28:07 +0000
Message-ID: <58375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58375
X-GitHub-Login: sballert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I try to use the grpc package from the current unstable channel, then this builds only the static libraries.
```
> ls /nix/store/83xh6xap4l4x5xqynwb7fbkf1bf2xcqa-grpc-1.18.0/lib/  
     
cmake                    
libaddress_sorting.a     
libgpr.a                 
libgrpc.a                
libgrpc++.a              
libgrpc_cronet.a         
libgrpc++_cronet.a       
libgrpc_csharp_ext.so    
libgrpc++_error_details.a
libgrpc_plugin_support.a 
libgrpcpp_channelz.a     
libgrpc++_reflection.a   
libgrpc_unsecure.a       
libgrpc++_unsecure.a                  
```
I tried to add `"-DBUILD_SHARED_LIBS=ON"` to the `cmakeFlags`, then cmake tries to build the shared libraries, but fails with the following error:
```
....
[ 81%] Building CXX object CMakeFiles/grpc++_cronet.dir/src/cpp/server/health/health_check_ser
vice.cc.o                                                                                    
[ 81%] Running gRPC C++ protocol buffer compiler on src/proto/grpc/channelz/channelz.proto
/home/sballert/projects/grpc-helloworld/pkgs/source/build/grpc_cpp_plugin: error while loading
 shared libraries: libgrpc_plugin_support.so: cannot open shared object file: No such file or 
directory                                                                                    
--grpc_out: protoc-gen-grpc: Plugin failed with status code 127.
make[2]: *** [CMakeFiles/grpcpp_channelz.dir/build.make:64: gens/src/proto/grpc/channelz/chann
elz.grpc.pb.cc] Error 1                                                                      
make[1]: *** [CMakeFiles/Makefile2:185: CMakeFiles/grpcpp_channelz.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 81%] Building CXX object CMakeFiles/grpc++_cronet.dir/src/cpp/server/health/health_check_ser
vice_server_builder_option.cc.o     
...
```
Maybe this is an grpc issue?

### Steps to reproduce
```
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "helloworld";
  buildInputs = [ grpc ];
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.30, NixOS, 19.09pre173166.373488e6f4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre173166.373488e6f4c"`
 - channels(sballert): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58375
