From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Tue, 20 Dec 2016 00:27:15 +0000
Message-ID: <20579.c268118577@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-268118577
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the error it looks like user-chroot fails to mount one of the following directories:

```
mounts = { '/' => 'host',                                                                                                                                                    
           '/proc' => nil,                                                                                                                                                   
           '/sys' => nil,                                                                                                                                                    
           '/nix' => nil,                                                                                                                                                    
           '/tmp' => nil,                                                                                                                                                    
           '/var' => nil,                                                                                                                                                    
           '/run' => nil,                                                                                                                                                    
           '/dev' => nil,                                                                                                                                                    
           '/home' => nil,                                                                                                                                                   
         }                                                                                                                                                                  
```
