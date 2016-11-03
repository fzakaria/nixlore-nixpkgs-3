From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZSH getent
Date: Thu, 03 Nov 2016 21:23:05 +0000
Message-ID: <20138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20138
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `getent` command is replaced by zsh with a function. In share/zsh/5.2/function/compaudit there is a check

```
[[ -x /usr/bin/getent ]] || getent() {
...etc
```

Should we just undefine that function or is this better to address with upstream?

### Steps to reproduce

Use zsh on a machine where getent is not at that location.

## Technical details

* System: (NixOS: 17.03.git.ad50658)
* Nix version: (1.11.4)
* Nixpkgs version: 17.03pre94694.fa4167c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20138
