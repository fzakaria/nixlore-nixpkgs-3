From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Sat, 06 Dec 2014 19:55:49 +0000
Message-ID: <5227.c65911312@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-65911312
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`A file containing SQL statements to be executed on the first startup. Can be used for granting certain permissions on the database`
The current documentation for this option is highly ambiguous. What does "first" mean? First since boot? First after enabling it in a sequence of enabling and disabling? (I don't need an answer to this question, this is a rhetorical question.) 

To completely destroy this piece of documentation, I will present the next sequence of events whcih are valid NixOS states and which is consistent with the documentation:

```
To prove: NixOS is dysfunctional.
1. configure the system as specified
2. enable mysql
3. name this system state CORRECT
3. configure the system without the initialScript
4. configure the system as in (1)
5. go to (2)
6. We are now potentially in a different state than CORRECT, which I will aptly name BROKEN. 
7. As you might have observed by now, the socalled "functional" NixOS is now "dysfunctional". 
8. QED. 
```

It is completely valid for a NixOS compatible system implementer to write an implementation of initialScript which works like that. 

In conclusion, the initialScript option is ill-conceived. More in general, NixOS is badly documented and additionally, such sloppyness makes me wonder about the rest of the system as step 1 of programming is being able to communicate well, and this is a skill which is apparently not present in whoever wrote this initialScript option first. 

The basic idea of Nix is sound, but I would like to see contributions by people who really shouldn't be contributing (or writing software) kept out. I didn't check the commit log for this particular feature, but this should never have entered the stable NixOS distribution. 

Finally, I would like to remark that we already have crappy systems; we don't need another one.
