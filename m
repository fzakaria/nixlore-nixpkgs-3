From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.tor.hiddenServices should allow specification of the privateKeyFile
Date: Thu, 09 Jan 2020 21:11:59 +0000
Message-ID: <77395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77395
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm not sure how a system is meant to be reproducible currently if it uses `services.tor.hiddenServices`. I didn't thoroughly investigate, but presumably the private keys are not deterministic and thus they must get built at runtime if not present.

This makes sense, but there should probably also be a way that I can ship keys git-crypt'ed and then reference their path to be passed to the config file opaquely (such that Tor will load from the path, rather than Nix copying into the store). 

What I have now:
```nix
{
 services.tor.hiddenServices = {
    "ssh" = {
      name = "ssh";
      map = [{ port = "22"; }];
      version = 3;
    };
  };
}
```

What I want:
```nix
{
 services.tor.hiddenServices = {
    "ssh" = {
      name = "ssh";
      map = [{ port = "22"; }];
      privateKeyFile = "../machines/raspberry/hs-ssh.key";
      version = 3;
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77395
