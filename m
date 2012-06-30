From: "gitfoxi" <gitfoxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Curl bug makes nix all mental. One-line fix.
Date: Sat, 30 Jun 2012 04:36:18 +0000
Message-ID: <28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28
X-GitHub-Login: gitfoxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solves a hideous bug which affects lots of things including nix-env.
The question now is, how to rebuild everything that depends directly or indirectly on curl?

More about the underlying bug and its resolution here:
    http://comments.gmane.org/gmane.comp.web.curl.library/33285

Bug looks like this:

```
curl google.com
curl: (7) Failed to connect to 74.125.224.35: Invalid argument
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28
base-commit: 3b0d9374a473d09df5f62e693f21ced124bbf662
