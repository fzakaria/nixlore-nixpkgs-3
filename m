From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bundler-env: add .env
Date: Wed, 04 Feb 2015 16:51:18 +0000
Message-ID: <6147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6147
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `.env` to `bundlerEnv`-generated derivations, allowing one to do

```
> nix-shell -A mygem.env
```

and have all environment of `mygem` inside a shell (with all required gems including itself), with working `irb`. The idea was shamelessly taken from @peti's `haskell-ng`.

I have found no other way to make a shell which would have needed gems -- maybe I have overlooked something? Also, I don't have big Ruby and gems expertise, so I've probably done something in ugly or plain wrong way.

cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6147
base-commit: b45aa294d430af6588d65878c82e1eabc33e8576
