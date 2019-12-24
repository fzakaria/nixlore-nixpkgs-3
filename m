From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos tries to start/stop "-.mount" target
Date: Tue, 24 Dec 2019 19:37:21 +0000
Message-ID: <4002.c568795138@nixpkgs.nixlore.dev>
In-Reply-To: <4002@nixpkgs.nixlore.dev>
References: <4002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4002#issuecomment-568795138
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat please reopen, I think we have a regression. I also have this issue. Log is basically the same:

```
   sudo nixos-rebuild switch
[sudo] wachtwoord voor jappie: 
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for jappie...
setting up tmpfiles
Failed to start basic.target: Unit -.mount is masked.
Failed to start graphical.target: Unit -.mount is masked.
Failed to start local-fs.target: Unit -.mount is masked.
Failed to start multi-user.target: Unit -.mount is masked.
Failed to start swap.target: Unit -.mount is masked.
warning: error(s) occurred while switching to the new configuration
```

It's masked in systemctl:

```
● -.mount                                                                                       masked active mounted   /                        
```
