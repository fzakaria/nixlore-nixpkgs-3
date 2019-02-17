From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Sun, 17 Feb 2019 19:28:31 +0000
Message-ID: <50891.c464498282@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-464498282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     services.tinydns.records = [
>       { data = ".example.com:1.2.3.4:a"; }
>       { SRV = f: f "_some.service.example.com" 1 1 123 "server.example.com."; }
>     ];

I'm not a fan of this representation, because
- What does it mean when an attribute set has a `data` and a `SRV` key?
- Having to pass a function as config is in general discouraged as these aren't serializable. See also https://github.com/NixOS/nixpkgs/pull/44601 as well.
- The function is really just used as a way to get a library function in scope without having to import the library, which is weird
- The arguments of the function are hard to know what they are. In NixOS I especially like how all options have a proper name, this would eliminate that benefit.

So instead I propose this:

```nix
{ lib, ... }: {
  services.tinydns.records = with lib.dns; [
    (raw ".example.com:1.2.3.4:a")
    (srv "_some.service.example.com" 1 1 123 "server.example.com.")
  ];
}
```

Where these functions are defined somewhat like this in `lib/dns.nix`:
```nix
{
  raw = data: {
    type = "raw";
    value = data;
  };
  
  srv = service: priority: weight: port: target: {
    type = "srv";
    inherit service priority weight port target;
  };
  
  # ...
}
```

Namely, these functions should just capture the arguments, leaving the interpretation and encoding to tinydns. Therefore these functions should be compatible and usable by other dns servers as well. Like this, the user is still free to use full attribute names (which will also be in the docs).
