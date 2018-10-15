From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to enforce ordering of programs.ssh.extraConfig ?
Date: Mon, 15 Oct 2018 10:40:32 +0000
Message-ID: <48456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48456
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The ssh-config is not a commutative monoid,   You can't combine them in
arbitrary ways to get a valid config  
But currently they are considered like that ,and the configs get merged to a single string if
you define `programs.ssh.extraConfig` in multiple modules.
(e.g. https://unix.stackexchange.com/questions/16571/multiple-host-in-ssh-config).

Another example:

This 
```
Port 22
# merge happens here
Host github.com
Hostname ssh.github.com
Port 443
```

Is very different from:

```

Host github.com
Hostname ssh.github.com
Port 443
# merge happens here
Port 22
```

Is there a way we can force ordering of the `extraConfig` directives, such that when merging,
stuff from a certain modules `X` is always above stuff from another module `Y`? Are there
other examples of config files where these priorities matter?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48456
