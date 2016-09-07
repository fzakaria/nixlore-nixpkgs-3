From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acme: Fails to build if port 1234 is in use
Date: Wed, 07 Sep 2016 18:23:17 +0000
Message-ID: <18399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18399
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At least one of the acme standalone tests binds to port 1234. If this port was in use, then the tests will fail and acme will fail to build.
### Steps to reproduce
```
netcat -l -p 1234 &
nix-build "<nixpkgs>" -A pythonpackages.acme
```
## Technical details
- System: 16.09pre90208.f19c961 (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: 16.09pre90254.6b20d5b
## Suggested solution

The most reliable solution should be to run builds in a separate networking namespace, aka. partial containerization.

This can be done relatively trivially with `ip netns`. Example:
```
netcat -lp 1234 &
# Port 1234 is now in use. Try to use it again...
netcat -lp 1234 # Will fail.

# Setup a new networking namespace:
NS=$(dd if=/dev/urandom count=1 bs=64 | sha256sum | awk '{print $1}')
ip netns add $NS
ip netns exec $NS bash

# We're now in a totally distinct namespace!
ping 8.8.8.8  # Will fail, unless you make an effort to connect it. That's positive though, right?
netcat -lp 1234  # Succeeds! Success.
exit

# Clean up.
ip netns del $NS
```
This is something that would be best applied to _everything_, necessitating a mass rebuild. Additionally, it requires root access to set things up. A suitable compromise might be to run the nixbld users in distinct namespaces, one per user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18399
