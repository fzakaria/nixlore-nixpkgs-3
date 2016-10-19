From: "dan-passaro" <dan-passaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using `nix-env -i` to install (Python) libraries should generate a warning message.
Date: Wed, 19 Oct 2016 15:43:45 +0000
Message-ID: <19692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19692
X-GitHub-Login: dan-passaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New users experimenting with nix might be confused to find this doesn't work:

```
$ nix-env -i python3-3.5.2 python3.5-requests
$ python -c 'import requests'
```

Since `nix-env -i` is used to imperatively build an environment, perhaps it makes sense that a command like

```
$ nix-env -i python3.5-requests
```

generates a warning message, and points the user to the docs section explaining the how to use Python libraries with Nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19692
