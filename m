From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pelican: pelican-quickstart created sites depend on installed bash version
Date: Thu, 05 Oct 2017 04:52:29 +0000
Message-ID: <30116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30116
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The develop-server.sh script created by pelican-quickstart has the full path to bash in the shebang line, e.g.

```
#!/nix/store/flb9ar1xdd13c606aa4my9miy3iv4vyk-bash-4.4-p12/bin/bash
```

This is in my opinion undesirable as it binds the project to that installed bash version, and injects 'nixism' into a user project by default.

### Steps to reproduce

- Install pelican
- Create a new site with pelican-quickstart
- Look at the created develop-server.sh

## Technical details

* System: 17.09.git.c64074f (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09beta1452.c3176eed6f
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30116
