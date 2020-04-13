From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Mon, 13 Apr 2020 09:01:12 +0000
Message-ID: <85039.c612817281@nixpkgs.nixlore.dev>
In-Reply-To: <85039@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#issuecomment-612817281
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided examplels are not useful without models (or a mainboard file to overwrite the name, I guess? Haven't actually double checked the code, or verified how that works in practice), which is why I assume they do not get installed - they do not work as is in my experience at least.

I've not seen `--guess-labels` work frequently, if at all, but here's a Dell example:
```
memory stick 'A1' is located at 'Not Specified'            
memory stick 'A2' is located at 'Not Specified'            
memory stick 'A3' is located at 'Not Specified'                                
memory stick 'A4' is located at 'Not Specified'            
memory stick 'A5' is located at 'Not Specified'            
memory stick 'A6' is located at 'Not Specified'               
memory stick 'A7' is located at 'Not Specified'           
memory stick 'A8' is located at 'Not Specified'           
memory stick 'A9' is located at 'Not Specified'           
memory stick 'A10' is located at 'Not Specified'              
memory stick 'A11' is located at 'Not Specified'           
memory stick 'A12' is located at 'Not Specified'                         
memory stick 'B1' is located at 'Not Specified'                        
memory stick 'B2' is located at 'Not Specified'                                
memory stick 'B3' is located at 'Not Specified'            
memory stick 'B4' is located at 'Not Specified'            
memory stick 'B5' is located at 'Not Specified'               
memory stick 'B6' is located at 'Not Specified'            
memory stick 'B7' is located at 'Not Specified'            
memory stick 'B8' is located at 'Not Specified'            
memory stick 'B9' is located at 'Not Specified'            
memory stick 'B10' is located at 'Not Specified'
memory stick 'B11' is located at 'Not Specified'
memory stick 'B12' is located at 'Not Specified'
```
And here's a somewhat more useful Supermicro example.
```
memory stick 'P1_DIMMA1' is located at 'P0_Node0_Channel0_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'P1_DIMMB1' is located at 'P0_Node0_Channel1_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'P1_DIMMC1' is located at 'P0_Node0_Channel2_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'P2_DIMME1' is located at 'P1_Node1_Channel0_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'P2_DIMMF1' is located at 'P1_Node1_Channel1_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'P2_DIMMG1' is located at 'P1_Node1_Channel2_Dimm0'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'NO DIMM' is located at 'NO DIMM'
memory stick 'NO DIMM' is located at 'NO DIMM'
```
I've not seen Dell/HP servers return more useful info than that, though that's with the caveat of only trying a limited set of Dell and HP servers.
