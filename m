From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port 2015-11-10 -> 2016-04-18
Date: Mon, 05 Sep 2016 10:58:03 +0000
Message-ID: <18228.c244719635@nixpkgs.nixlore.dev>
In-Reply-To: <18228@nixpkgs.nixlore.dev>
References: <18228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18228#issuecomment-244719635
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry https://github.com/NixOS/nixpkgs/pull/18305 :D
Mind you, it's not a file manager like acme.

As for genode, looks like even plumber will struggle there. Protocols aside, the more IPC & processing your messages need to go through, the smarter the heuristics plumber will need. Like, this is just the bits I have to deal with man pages on nix:

```
# explicit system's man index entries
# for instance _man(1)_instead of just man(1)
type is text
data matches '(_)([a-zA-ZÂ¡-ï¿¿0-9_\-./]+)\(([1-8])\)'
plumb start $terminal -F -e 'man --pager=less '$2' '$1''

# plan9port's man index entries are synthesized
type is text
data matches '([a-zA-ZÂ¡-ï¿¿0-9_\-./]+)\(([1-8])\)'
arg isfile  $plan9'/man/man'$2'/'$1'.'$2 # system's won't be found
plumb start rc -c ''$plan9'/bin/man '$2' '$1' >[2=1] | nobs | plumb -i -d edit -a ''action=showdata filename=/plan9/man/'$1'('$2')'''

# system's man index entries
type is text
data matches '([a-zA-ZÂ¡-ï¿¿0-9_\-./]+)\(([1-8])\)'
plumb start $terminal -F -e 'man --pager=less '$2' '$1''
```

So it's:
1. Does it have an underscore before the entry(number) as in _entry(number)? If it does, it's a system entry.
2. Does it exist in the plan9 man pages folder? If it does, it's a plan9 man page.
3. Fallback on the system's man pages.

And that's just to deal with two man programs and databases conflicting... It doesn't even begin to deal with walking through source files in the nix store so I can only imagine the pains it will take to go cross VM...

It's why I'm looking towards simplifying my workflow on more popular or simpler tools like sam. I really want that acme\plumber grade integration but without the whole system playing along (or at least, acme able to work with white spaces in file\dir names), it has become increasingly difficult to maintain everything in proper working order.

Well, that's just my two bit on the issue if you do end up working on the problem. Learning from the past and all that... :)
