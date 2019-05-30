From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages: automatic regeneration is hard to audit
Date: Thu, 30 May 2019 14:02:44 +0000
Message-ID: <62243.c497340506@nixpkgs.nixlore.dev>
In-Reply-To: <62243@nixpkgs.nixlore.dev>
References: <62243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62243#issuecomment-497340506
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was wrong that it was all of them. But it is a vast majority of them.
```
$ cat pkgs/development/node-packages/node-packages-v10.nix | grep https | grep url | grep -v "https://registry.npmjs.org"                           
        url = https://codeload.github.com/component/emitter/tar.gz/1.0.1;                                                                                                     
        url = https://codeload.github.com/component/global/tar.gz/v2.0.1;                                                                                                     
        url = "https://github.com/okTurtles/native-dns-cache.git";                                                                                                            
        url = "https://github.com/okTurtles/node-dns.git";                                                                                                                    
        url = "https://github.com/okTurtles/native-dns-packet.git";                                                                                                           
        url = "https://github.com/okTurtles/native-dns-packet.git";                                                                                                           
        url = "https://github.com/laurent22/node-emoji.git";                                                                                                                  
        url = https://codeload.github.com/ciaranj/node-oauth/legacy.tar.gz/master;                                                                                            
        url = "https://github.com/mixu/node-tabtab.git";                                                                                                                      
        url = https://codeload.github.com/LearnBoost/node-XMLHttpRequest/tar.gz/0f36d0b5ebc03d85f860d42a64ae9791e1daa433;                                                     
      url = "https://github.com/TediCross/TediCross.git";  
```
