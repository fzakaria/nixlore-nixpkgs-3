From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl privilages lost on update to 17.03.1437.a2c7482319
Date: Sun, 16 Jul 2017 08:19:34 +0000
Message-ID: <27254.c315593587@nixpkgs.nixlore.dev>
In-Reply-To: <27254@nixpkgs.nixlore.dev>
References: <27254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27254#issuecomment-315593587
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually this privilege is granted for local users. You might check first that you have
a proper local session in logind:

```
$ loginctl                                                                                                                                                                                                                             
   SESSION        UID USER             SEAT             TTY                                                                                                                                                                                   
         1       1000 joerg            seat0 
$ loginctl show-seat seat0                                                                                                                                                                                                             
Id=seat0                                                                                                                                                                                                                                      
ActiveSession=1                                                                                                                                                                                                                               
CanMultiSession=yes                                                                                                                                                                                                                           
CanTTY=yes                                                                                                                                                                                                                                    
CanGraphical=yes                                                                                                                                                                                                                              
Sessions=1                                                                                                                                                                                                                                    
IdleHint=no                                                                                                                                                                                                                                   
IdleSinceHint=0                                                                                                                                                                                                                               
IdleSinceHintMonotonic=0
```
