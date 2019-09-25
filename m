From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkd cannot match interface types
Date: Wed, 25 Sep 2019 14:49:48 +0000
Message-ID: <49534.c535060026@nixpkgs.nixlore.dev>
In-Reply-To: <49534@nixpkgs.nixlore.dev>
References: <49534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49534#issuecomment-535060026
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just confirmed that this issue is fixed on 19.09:

Host network:
```
networkctl status vz-nixos
● 8: vz-nixos                                                                                                                
               Link File: /nix/store/gg0ppshg45gksxsq2jbjbhvm3mk70vq9-systemd-243/lib/systemd/network/99-default.link        
            Network File: /nix/store/gg0ppshg45gksxsq2jbjbhvm3mk70vq9-systemd-243/lib/systemd/network/80-container-vz.network
                    Type: bridge                                                                                             
                   State: routable (configured)                                                    
                  Driver: bridge                                                                                             
              HW Address: fa:4b:0c:87:73:6b                                                                                  
                     MTU: 1500 (min: 68, max: 65535)                                                                         
           Forward Delay: 15s                                                                                                
              Hello Time: 2s                                                                                                 
                 Max Age: 20s                                                                                                
             Ageing Time: 5min                                                                                               
                Priority: 32768                                                                                              
                     STP: no                                                                                                 
  Multicast IGMP Version: 2                                                                                                  
    Queue Length (Tx/Rx): 1/1                                                                                                
                 Address: 192.168.210.1                                                                                      
                          169.254.244.253                                                                                    
                          fe80::f84b:cff:fe87:736b 
```

Two `nspawn` containers (Created with `nixos-instal`)  both get an IP:

```
[root@arianvp:~]# machinectl list
MACHINE CLASS     SERVICE        OS    VERSION           ADDRESSES       
test1   container systemd-nspawn nixos 20.03.git.0092f2e 192.168.210.32… 
test2   container systemd-nspawn nixos 20.03.git.0092f2e 192.168.210.184…
```

Contained side gets configured correctly too:

```
[root@test1:~]# networkctl status -a
● 1: lo                                    
             Link File: n/a                
          Network File: n/a                
                  Type: loopback           
                 State: carrier (unmanaged)
                   MTU: 65536              
  Queue Length (Tx/Rx): 1/1                
               Address: 127.0.0.1          
                        ::1                

● 2: host0                                                                                                                    
             Link File: n/a                                                                                                   
          Network File: /nix/store/gg0ppshg45gksxsq2jbjbhvm3mk70vq9-systemd-243/lib/systemd/network/80-container-host0.network
                  Type: ether                                                                                                 
                 State: routable (configured)                                                       
            HW Address: 42:ef:e5:e2:77:59                                                                                     
                   MTU: 1500 (min: 68, max: 65535)                                                                            
  Queue Length (Tx/Rx): 1/1                                                                                                   
      Auto negotiation: no                                                                                                    
                 Speed: 10Gbps                                                                                                
                Duplex: full                                                                                                  
                  Port: tp                                                                                                    
               Address: 192.168.210.32                                                                                        
                        169.254.22.221                                                                                        
                        fe80::40ef:e5ff:fee2:7759                                                                             
               Gateway: 192.168.210.1                                                                                         
             Time Zone: Europe/Amsterdam                                                                                      
          Connected To: test2 on port host0                                                                                   
                        arianvp.me on port vz-nixos    
```


Play around with this yourself with my `systemd-nspawn` module (Which I eventually want to use as a base for `nixos-container` in 20.03)

https://github.com/arianvp/nixos-stuff/blob/master/modules/containers-v2.nix
https://github.com/arianvp/nixos-stuff/blob/master/configs/arianvp.me/default.nix#L28-L35

Host network config:
https://github.com/arianvp/nixos-stuff/blob/master/configs/arianvp.me/network.nix
Container network config:
https://github.com/arianvp/nixos-stuff/blob/master/modules/containers-v2.nix#L33-L36
