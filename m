From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectral: v2019-03-03 -> v2019-08-15
Date: Thu, 15 Aug 2019 22:05:16 +0000
Message-ID: <65354.c521814211@nixpkgs.nixlore.dev>
In-Reply-To: <65354@nixpkgs.nixlore.dev>
References: <65354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65354#issuecomment-521814211
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now I can't get it to build. I switched it to cmake, per upstream, and added `qtkeychain` but I still get:

```
...
...
                                                                                                                                
--                           
-- =============================================================================                                                  
--                        libqtolm Build Information             
-- =============================================================================                                                  
-- Version: 0.1.0, API version: 0.1                              
-- Build type: Release                                                                                                          
-- Using compiler: GNU 7.4.0                                                                                                    
-- Using Qt 5.12.0 at /nix/store                                                                                                
-- Could NOT find Git (missing: GIT_EXECUTABLE)                  
-- Using system libolm                                           
-- =============================================================================                                                  
--                                                              
--                                                                                                                              
-- =============================================================================
--                        Quotient Build Information                                                                            
-- =============================================================================                     
-- Version: 0.6.0, API version: 0.6                              
-- Build type: Release                                                                                                          
-- Using compiler: GNU 7.4.0                                     
-- Install Prefix: /nix/store/mxnhxxp2d3ggrvxgbkzg2dqm29lff6vk-spectral-unstable-2019-08-15                                       
-- Using Qt 5.12.0 at /nix/store                                 
-- Could NOT find Git (missing: GIT_EXECUTABLE)                  
-- Using in-tree libQtOlm                                        
-- =============================================================================                                                  
--                                                               
CMake Error at CMakeLists.txt:89 (find_package):                 
  By not providing "FindQt5Keychain.cmake" in CMAKE_MODULE_PATH this project                                                      
  has asked CMake to find a package configuration file provided by                                                                
  "Qt5Keychain", but CMake did not find one.                     

  Could not find a package configuration file provided by "Qt5Keychain" with                                                      
  any of the following names:                                    

    Qt5KeychainConfig.cmake                                      
    qt5keychain-config.cmake                                     

  Add the installation prefix of "Qt5Keychain" to CMAKE_PREFIX_PATH or set                                                        
  "Qt5Keychain_DIR" to a directory containing one of the above files.  If                                                         
  "Qt5Keychain" provides a separate development package or SDK, be sure it                                                        
  has been installed.                                            


-- Configuring incomplete, errors occurred!                      
See also "/build/spectral-086891e/build/CMakeFiles/CMakeOutput.log".                                                              
See also "/build/spectral-086891e/build/CMakeFiles/CMakeError.log".                                                               
builder for '/nix/store/j6i3gibakdr6316z7382k0n8rwi8lbl4-spectral-unstable-2019-08-15.drv' failed with exit code 1 
```
