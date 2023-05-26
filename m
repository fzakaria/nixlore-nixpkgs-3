From: "paigeadelethompson" <paigeadelethompson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables: iif/oif startup problems
Date: Fri, 26 May 2023 21:47:20 +0000
Message-ID: <71227.c1564993943@nixpkgs.nixlore.dev>
In-Reply-To: <71227@nixpkgs.nixlore.dev>
References: <71227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71227#issuecomment-1564993943
X-GitHub-Login: paigeadelethompson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively you can use wildcard names with `iifname` and `oifname` however it's the difference between using numeric indices for interface names (iif) and a string compare /  string expression. A third alternative: 

```
set fast_in_private_interfaces { 
  type iif; 
}

chain dont_you_love_my_chain_mane { 
  iif @fast_in_private_interfaces accept
  iifname "wlp*" accept
}
```

then later you can add iif's to the set from the command line as you please, but sets can be empty I made this work once but decided I didn't care about making the ruleset this abstract. It's still nice to know though and handy to say the least. 

Disclaimer: 
last I checked if you try to use wildcards in a set (eg a typeof iifname, nftables will sefault upon parsing; they may or may not have fixed this, but if you try to do that you definitely should check and make sure it's intended to work that way I don't think it is, it doesn't make a whole lot of sense to use a wildcard as a set element IMHO, but curiosity got the better of me once. 

Asides from the obvious difference in iif and iifname you also have to use typeof for iifname which I believe implies a higher level of abstraction is used; I could be mistaken but this might be the difference between a 5 tuple element (iif) which might be less expensive than unpacking to something more extract. I saw the information about the difference between the two somewhere but I can't find it at the moment. If it works for your purposes, cool I just thought I'd point this out in any case. 

EDIT: 
also this may work in theory with interfaces which come to exist later but I actually don't recall; I think I ended up having to reload the tables so maybe this doesn't work for transient interfaces; seems like it would be a lot more work to make that work correctly. You might e-mail the nftables mailing list and ask them if they ever thought about that when they decided to add wildcards maybe it's supposed to or maybe they never thought about it. 

If you did end up e-mailing them, you might ask about adding a coalesce operator for interface names or something. ex: `iif?`but it would still have the same problem where the ruleset needs to be re-compiled for transient interfaces
