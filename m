From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overrideDerivation, buildInputs, and buildPython* is awkward
Date: Tue, 14 Mar 2017 20:45:01 +0000
Message-ID: <23897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23897
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried today to call something like the following:

```nix
somePythonPackage.overrideDerivation (orig: {
  propagatedBuildInputs = orig.propagatedBuildInputs ++ [ pythonPackages.foo ];
}
```

Can you guess what happened? It wasn't what I expected 😄 It did nothing at all!

Hint: think native

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23897
