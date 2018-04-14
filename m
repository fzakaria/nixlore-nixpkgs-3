From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme
Date: Sat, 14 Apr 2018 18:26:13 +0000
Message-ID: <34422.c381349690@nixpkgs.nixlore.dev>
In-Reply-To: <34422@nixpkgs.nixlore.dev>
References: <34422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34422#issuecomment-381349690
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm i've figured out what is going on in the mergin issue:

with this code i was able to merge the 'domain' properly.
```
  myDomain = mkOptionType {
    name = "myDomain";
    merge = mergeEqualOption;
  };
...
  certOpts = { name, ... } @ toplevel: {
    options = {
      domain = mkOption {
        type = myDomain;
        description = "Domain to fetch certificate for (defaults to the entry name)";
      };
```
**note: **
* mergeEqualOption can be found in `<nixpkgs>/lib/options.nix` and is used by `types.bool`
* other attributes, as `email` for instance, also need this 'special' type to merge correctly
