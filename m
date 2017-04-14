From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Fri, 14 Apr 2017 02:10:40 +0000
Message-ID: <24844.c294068246@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-294068246
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Profpatsch | Ah, I understand now!                                           
Profpatsch | The problem with rpath.                                         
Profpatsch | So you have one rpath entry for each haskell Dependency.        
Profpatsch | And it tries to find foobar.so                                  
   dtzWill | and looks through all the things                                
Profpatsch | It will linearly stat *every* rpath entry until it finds the so.
Profpatsch | which means n^2                                                 
Profpatsch | Or probably (n^2)/2 in the mean case.                           
    hodapp | Still O(n^2) :P                                                 
Profpatsch | purs has 168 deps                                               
Profpatsch | -5 for the normal .so’s the Haskell runtime needs               
Profpatsch | 163^2 = 26.5k                                                   
Profpatsch |  /2 and we arrive at the 13k misses I measured before.          
Profpatsch | Science!                                                        
   dtzWill | ٩(^ᴗ^)۶                                                         
    hodapp | hah                                                             
```
