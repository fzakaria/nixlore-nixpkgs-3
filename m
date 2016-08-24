From: "despairblue" <despairblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchcargo is non-deterministic
Date: Wed, 24 Aug 2016 16:07:45 +0000
Message-ID: <14125.c242120841@nixpkgs.nixlore.dev>
In-Reply-To: <14125@nixpkgs.nixlore.dev>
References: <14125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14125#issuecomment-242120841
X-GitHub-Login: despairblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed my configuration.nix to include that: 

```
  environment.systemPackages = with pkgs; [
    # ...
    (pkgs.lib.overrideDerivation pkgs.exa (attrs: {
      depsSha256 = "1klg78ynqvj5gbs4cqsah4vmdfv8iv2va4fsv41l3g0ssja6z5xm";
    }))
    # ...
  ];
```

but to no avail :confused:
