From: "jhillyerd" <jhillyerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built-in cross compile not working for non-simple cases
Date: Sat, 15 Dec 2018 23:41:23 +0000
Message-ID: <52260.c447605973@nixpkgs.nixlore.dev>
In-Reply-To: <52260@nixpkgs.nixlore.dev>
References: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260#issuecomment-447605973
X-GitHub-Login: jhillyerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not appear to be the case:

```
$ tar tzf go1.11.4.linux-amd64.tar.gz |grep \\.h\$                                                                                        
go/misc/cgo/life/life.h                                                                                                                    
go/misc/cgo/test/gcc68255/c.h                                                                                                              
go/misc/cgo/test/issue20266/issue20266.h                                                                                                   
go/misc/cgo/test/issue26213/jni.h                                                                                                          
go/misc/cgo/test/issue4339.h                                                                                                               
go/misc/cgo/test/issue8331.h                                                                                                               
go/misc/cgo/testplugin/src/issue25756/plugin/life.h                                                                                        
go/misc/cgo/testsovar/cgoso_c.h                                                                                                            
go/misc/swig/callback/callback.h                                                                                                           
go/pkg/include/asm_ppc64x.h                                                                                                                
go/pkg/include/funcdata.h                                                                                                                  
go/pkg/include/textflag.h                                                                                                                  
go/src/debug/dwarf/testdata/line1.h                                                                                                        
go/src/debug/gosym/pclinetest.h                                                                                                            
go/src/runtime/asm_ppc64x.h                                                                                                                
go/src/runtime/cgo/libcgo.h                                                                                                                
go/src/runtime/cgo/libcgo_unix.h                                                                                                           
go/src/runtime/funcdata.h                                                                                                                  
go/src/runtime/go_tls.h                                                                                                                    
go/src/runtime/syscall_nacl.h                                                                                                              
go/src/runtime/textflag.h                                                                                                                  
go/src/runtime/tls_arm64.h                                                                                                                 
go/src/vendor/golang_org/x/crypto/curve25519/const_amd64.h
```
