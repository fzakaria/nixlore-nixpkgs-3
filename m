From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emojione font not picked up by system
Date: Fri, 21 Oct 2016 21:49:25 +0000
Message-ID: <19754.c255473743@nixpkgs.nixlore.dev>
In-Reply-To: <19754@nixpkgs.nixlore.dev>
References: <19754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19754#issuecomment-255473743
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try the following instead:

```
# /etc/nixos/configuration.nix
  fonts = {                                                                                                                                                                  
     enableFontDir = true;                                                                                                                                                   
     fonts = with pkgs; [ 
         emojione                                                                                                                                                                                                                                                                                                                     
     ];                                                                                                                                                                      
  }; 
```
