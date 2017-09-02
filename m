From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asynk.py does not work
Date: Sat, 02 Sep 2017 09:21:21 +0000
Message-ID: <28790.c326733065@nixpkgs.nixlore.dev>
In-Reply-To: <28790@nixpkgs.nixlore.dev>
References: <28790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28790#issuecomment-326733065
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[11:20:53.840    ERROR] Error (global name 'vobject' is not defined) parsing vCard object for 571e65e2-178b-4d34-a713-51a40cdd8739                                                                
Traceback (most recent call last):              
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/bin/.asynk.py-wrapped", line 1125, in <module>                                                                                    
    main()                                      
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/bin/.asynk.py-wrapped", line 80, in main                                                                                          
    asynk.dispatch()                            
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/bin/.asynk.py-wrapped", line 511, in dispatch                                                                                     
    res = getattr(self, self.get_op())()        
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/bin/.asynk.py-wrapped", line 795, in op_sync                                                                                      
    sync.prep_lists(self.get_sync_dir())        
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/sync.py", line 283, in prep_lists                                                                                           
    return self._prep_lists_2_way(self.get_f1(), self.get_f2())                                  
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/sync.py", line 179, in _prep_lists_2_way                                                                                    
    f2.prep_sync_lists(f1.get_dbid(), f2sl)     
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/folder_cd.py", line 66, in prep_sync_lists                                                                                  
    curi  = self.get_itemids(pname, destid)     
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/folder_cd.py", line 119, in get_itemids                                                                                     
    self._refresh_contacts()                    
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/folder_cd.py", line 309, in _refresh_contacts                                                                               
    cons  = self.find_items(hrefs)              
  File "/nix/store/frsz5fwf82jpqa438rzh7632w09lyk5c-ASynK-2.0.0/asynk/folder_cd.py", line 182, in find_items                                                                                      
    cd = CDContact(self, vco=vobject.readOne(vcf.text), itemid=key)                              
NameError: global name 'vobject' is not defined 
```
