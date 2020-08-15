From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bind: allow zone declaration in nix expression
Date: Sat, 15 Aug 2020 12:32:26 +0000
Message-ID: <87973.c674391167@nixpkgs.nixlore.dev>
In-Reply-To: <87973@nixpkgs.nixlore.dev>
References: <87973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87973#issuecomment-674391167
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No hard opinion, but I'd probably put tools for zone-file generation separately, as they could be used more universally (typically in other DNS servers).

Where would you put it?

> thinking though perhaps I'm personally still unclear why
> 
> ```nix
> { name = "ns"; value = "192.168.1.1"; }
> ```
> 
> seems easier than
> 
> ```nix
> "ns A 192.168.1.1"
> ```
> 
> (using interpolations if need be)

The idea was to abstract away the implementation details (aka. zone file).
This way:
* the user can rely on nix, rather than reading through the zone-file specs before setting up a DNS server
* the user input can be type-checked

Reasoning on why not `nix A 192.168.1.1`
* As a user i wouldn't be sure if this implies a leading whitespace or not.
* As a user i'd have to check the file specs to see if it's possible to mix Tabs/Spaces, and check the module source to see which one is used

Also: This format works quite nicely with more complex setups, e.g.:
``` nix
  records = map # add default type (not required since it's already A)
    (x: x // { type = "A"; }) [
    { name = "toaster"; value = "10.0.3.1"; }
    { name = "localnews"; value = ip; }
    { name = "router"; value = ip; }
    { name = "ns"; value = ip; }
  ] ++ # reserved devices (aka poor man's zeroconf)
  map (x: { name = x.hostName; value = x.ipAddress; }) machines;
```
