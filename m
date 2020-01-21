From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ppft tests
Date: Tue, 21 Jan 2020 18:24:07 +0000
Message-ID: <78194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78194
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed ppft tests were disabled in [this commit](8ab3ba1f233790e5f3892df6ead2579fc9619b97). Was this done because

```nix
  checkPhase = ''
    python -m ppft.tests
  '';
```
failed? If so, the following works
```nix
  checkPhase = ''
    cd build
    python -m ppft.tests
  '';
```
@jonringer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78194
