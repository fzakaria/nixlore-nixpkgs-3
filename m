From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: cleanup and i686 version
Date: Sat, 03 Jun 2017 11:13:05 +0000
Message-ID: <26343.c305968467@nixpkgs.nixlore.dev>
In-Reply-To: <26343@nixpkgs.nixlore.dev>
References: <26343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26343#issuecomment-305968467
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build because of an not allowed reference to the build directory. @ttuegel might have more insights how to fix this.

```
...
installing                                                                                                                                                                                    
post-installation fixup                                                                                                                                                                       
stripping (with flags -S) in /nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/bin                                                                                            
patching script interpreter paths in /nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672                                                                                        
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/opt/kingsoft/wps-office/wpp: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                                         
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/opt/kingsoft/wps-office/install_fonts: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                               
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/opt/kingsoft/wps-office/wps: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                                         
head: write error: Broken pipe                                                                                                                                                                
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/opt/kingsoft/wps-office/et: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                                          
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/bin/wpp: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                                                             
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/bin/et: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"
/nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/bin/wps: interpreter directive changed from "/bin/bash" to "/nix/store/wb34dgkpmnssjkq7yj4qbjqxpnapq0lw-bash-4.4-p12/bin/bash"                                                                                                                                                                                             
checking for references to /build in /nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672...                                                                                     
RPATH of binary /nix/store/06pkl9cb8wf2qr61lsbgpg5aqpkax7fn-wpsoffice-10.1.0.5672/opt/kingsoft/wps-office/office6/libphonon.so.4.4.0 contains a forbidden reference to /build                 
                                                                                                                                                                                              
builder for ‘/nix/store/48likrg03x7794c5wkn6lmqvqngab99w-wpsoffice-10.1.0.5672.drv’ failed with exit code 1                                                                                   
error: build of ‘/nix/store/48likrg03x7794c5wkn6lmqvqngab99w-wpsoffice-10.1.0.5672.drv’ failed    
```
