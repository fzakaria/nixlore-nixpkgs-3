From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix `bind` broken build
Date: Thu, 26 Mar 2015 14:22:14 +0000
Message-ID: <7000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7000
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building bind with

```
nix-shell --pure -I nixpkgs=/path-to/nixpkgs -p bind
```

I get configure output error:

```
configure: error: found libjson include but not library.
```

This PR allows it to build again. I do not know if this is the correct way to resolve the issue, but it builds it on my machine.

cc/ @viric @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7000
base-commit: 636b25af67e573a625ae5cc5f0d203d99cbfb2f9
