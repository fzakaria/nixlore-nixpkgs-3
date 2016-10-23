From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve memory consumption of overriding functions
Date: Sun, 23 Oct 2016 20:52:01 +0000
Message-ID: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I won't have a chance to tackle this, but I'd like to write it down nevertheless.

I was recently on a dinner with @nbp since Mozilla had a hackathon in Ljubljana.

We discussed security updates, but while doing so, Nicolas came up with the idea how to solve memory inefficiency of overrides.
### Current implementation

`.override` and friends keep a thunk (unevaluated expression) of the original function and call it with new arguments.
### Efficient implementation

`.override` and friends keep a filename from which the function can be imported, import it and then call it with new arguments.

---

It has to be thought through if this will yield some other issues, but it's worth a try.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19815
