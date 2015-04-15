From: "cheecheeo" <cheecheeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update lastpass-cli to version 0.5.1
Date: Wed, 15 Apr 2015 17:43:11 +0000
Message-ID: <7396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7396
X-GitHub-Login: cheecheeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
  % nix-env -f $HOME/packages/nixpkgs/ -iA lastpass-cli
  replacing old ‘lastpass-cli-0.5.1’
  installing ‘lastpass-cli-0.4.0’

  % lpass login cheecheeo@gmail.com
  Error: Peer certificate cannot be authenticated with given CA certificates.
```

After:

```
  % nix-env -f $HOME/packages/nixpkgs/ -iA lastpass-cli
  replacing old ‘lastpass-cli-0.4.0’
  installing ‘lastpass-cli-0.5.1’

  % lpass login cheecheeo@gmail.com
  Success: Logged in as cheecheeo@gmail.com.
```

upstream fix: https://github.com/lastpass/lastpass-cli/issues/88

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7396
base-commit: 2bc813dc5c19fde9a1842293994e2275cec7d6ff
