From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snort-2.9.7.2 cannot be downloaded -> Fails nixos-rebuild
Date: Fri, 29 May 2015 19:55:49 +0000
Message-ID: <8065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8065
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did:

```
sudo nix-channel --update
sudo nixos-rebuild test
```

and it gave me:

```
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download snort-2.9.7.2.tar.gz from any mirror
builder for ‘/nix/store/sq9jaai089m8p0w1fgpslkkplld37j0i-snort-2.9.7.2.tar.gz.drv’ failed with exit code 1
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download daq-2.0.4.tar.gz from any mirror
builder for ‘/nix/store/rq38fv4p85xlcydhlvnfiqnclxkfx4vn-daq-2.0.4.tar.gz.drv’ failed with exit code 1
```

Whereas the second one was already reported in #7947 and should be fixed since, but unfortunately it still shows up. I'm not sure, though, whether the patch has already appeared in the unstable channel.

The first issue is still the version which is in master, at this moment. `daq` is on `2.0.5` already, which should fix the issue, seems it is not in the channel yet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8065
