From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pycurl tests fail on master
Date: Tue, 07 Jan 2020 09:26:42 +0000
Message-ID: <77201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77201
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
test_readdata_refcounting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                       
test_readfunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                    
test_readfunction_refcounting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                   
test_refcounting_bug_in_reset passed 1 out of the required 1 times. Success!                                                                                                                                                                                                   
test_reference_counting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                         
test_seekfunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                    
test_share_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                           
test_share_cycle passed 1 out of the required 1 times. Success!                                                                                                                                                                                                                
test_writedata_refcounting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                      
test_writefunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                   
test_writefunction_refcounting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                  
test_writeheader_refcounting passed 1 out of the required 1 times. Success!                                                                                                                                                                                                    
test_xferinfofunction_collection failed (2 runs remaining out of 3).                                                                                                                                                                                                           
        <class 'AssertionError'>                                                                                                                                                                                                                                               
        False is not true                                                                                                                                                                                                                                                      
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:253>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]                                                              
test_xferinfofunction_collection failed (1 runs remaining out of 3).                                                                                                                                                                                                           
        <class 'AssertionError'>                                                                                                                                                                                                                                               
        False is not true                                                                                                                                                                                                                                                      
        [<TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:253>, <TracebackEntry /build/pycurl-7.43.0.3/tests/util.py:192>, <TracebackEntry /build/pycurl-7.43.0.3/tests/memory_mgmt_test.py:285>]                                                              
test_xferinfofunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                
test_curl_ref passed 1 out of the required 1 times. Success!                                                                                                                                                                                                                   
test_opensocketfunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                              
test_seekfunction_collection passed 1 out of the required 1 times. Success!                                                                                                                                                                                                    
test_multi_socket_select passed 1 out of the required 1 times. Success!                                                                                                                                                                                                        
test_pause_via_call passed 1 out of the required 1 times. Success!                                                                                                                                                                                                             
test_pause_via_return passed 1 out of the required 1 times. Success!                                                                                                                                                                                                           
test_post_byte_buffer passed 1 out of the required 1 times. Success!                                                                                                                                                                                                           
test_post_fields_with_ampersand passed 1 out of the required 1 times. Success!                                                                                                                                                                                                 
test_post_file passed 1 out of the required 1 times. Success!                                                                                                                                                                                                                  
test_post_list_of_list_of_lists passed 1 out of the required 1 times. Success!                                                                                                                                                                                                 
test_post_list_of_tuple_of_tuples passed 1 out of the required 1 times. Success!                                                                                                                                                                                               
test_post_multiple_fields passed 1 out of the required 1 times. Success!                                                                                                                                                                                                       
test_post_single_field passed 1 out of the required 1 times. Success!                                                                                                                                                                                                          
test_post_tuple_of_lists_of_tuples passed 1 out of the required 1 times. Success!                                                                                                                                                                                              
test_post_tuple_of_tuple_of_lists passed 1 out of the required 1 times. Success!                                                                                                                                                                                               
test_post_tuple_of_tuples_of_tuples passed 1 out of the required 1 times. Success!                                                                                                                                                                                             
test_post_unicode_buffer passed 1 out of the required 1 times. Success!                                                                                                                                                                                                        
test_post_with_null_byte passed 1 out of the required 1 times. Success!                                                                                                                                                                                                        

===End Flaky Test Report===                                                                                                                                                                                                                                                    
===== 1 failed, 372 passed, 7 skipped, 9 deselected, 8 warnings in 38.56s ======
part1part2                                                                                                                                                                                                                                                                     
builder for '/nix/store/k4sck8z940a913qh92vvyrrd5kaxr1lp-python3.7-pycurl-7.43.0.3.drv' failed with exit code 1                                                                                                                                                                
cannot build derivation '/nix/store/q95295w0c6qjyb0vrcs6drgl62sv1b0g-system-config-printer-1.5.12.drv': 1 dependencies couldn't be built  
```
### Steps to reproduce

Trying to build it on master.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03pre202088.e89b21504f3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - channels(root): `"nixos-20.03pre203434.3ccbc8d8915"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77201
