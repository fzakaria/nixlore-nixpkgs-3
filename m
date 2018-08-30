From: "mfossen" <mfossen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enabling systemd.network leads to "cannot compare an integer with a string"
Date: Thu, 30 Aug 2018 00:11:45 +0000
Message-ID: <45724.c417148167@nixpkgs.nixlore.dev>
In-Reply-To: <45724@nixpkgs.nixlore.dev>
References: <45724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45724#issuecomment-417148167
X-GitHub-Login: mfossen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure, full lines I had that were working prior to upgrading the other day:
```
  systemd.network = {                                                                       
    enable = true;                                                   
    links = {                                 
      enp4s0 = {                                                                             
        enable = true;                                                                       
        linkConfig = { WakeOnLan="magic" ; };                                                
      };                                                
    };                                                                                      
  };                                                  
  services.wakeonlan.interfaces = [{                                                        
    interface = "enp4s0";                 
    method = "magicpacket";                                                   
  } ]; 
```
