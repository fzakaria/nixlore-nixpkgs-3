From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: password-store derivation does not properly allow overriding
Date: Mon, 18 Nov 2019 18:17:46 +0000
Message-ID: <73701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73701
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you create an overlay for the `pass` derivation, this works, but it fails to apply that override to the `pass` which is used by `pass.withExtensions`. This is due to `pass` being defined as such (where `generic` is a function that produces the derivation):

```
generic (env (_: [])) {
  withExtensions = extensions: generic (env extensions) {};
}
```

So when you overlay `pass`, you affect the outer derivation, but not the inner one brought into scope using `pass.withExtensions`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73701
