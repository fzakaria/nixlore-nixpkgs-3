From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unset mutableUsers requires a json file?
Date: Tue, 09 Sep 2014 20:08:52 +0000
Message-ID: <4016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4016
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing a rebuild with mutableUsers unset currently gets me:

```
error: in ‘toFile’: the file ‘users-groups.json’ cannot refer to derivation outputs, at 
  nixos/modules/config/users-groups.nix:304:10
```

Perhaps there should be a check or assertion placed somewhere?

I've tracked this to master commit 585983b, but guessing 1a75958 is the real one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4016
