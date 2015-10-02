From: "shdpl" <shdpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incorrect hostname --fqdn
Date: Fri, 02 Oct 2015 13:45:29 +0000
Message-ID: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183
X-GitHub-Login: shdpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether it's a bug of nixos, but i noticed unusual situation about my configuration.

This is invalid ( i think ) behavior

``` nix
{
  networking = { 
    hostName = "hostname";
    domain = "domain.tld";
  };
}
```

``` bash
# hostname --short
hostname
# hostname --domain
(none)
```

After small change results are correct

``` nix
{
  networking = { 
    hostName = "hostname";
    domain = "domain.tld";
    search = [ "domain.tld" ];
  };
}
```

``` bash
# hostname --short
hostname
# hostname --domain
domain.tld
```

Nothing huge, but if one needs hostname correct --fqdn solution is not totally obvious.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10183
