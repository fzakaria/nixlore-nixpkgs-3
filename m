From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pytest: do not store .pytest_cache in $out
Date: Thu, 10 May 2018 05:22:39 +0000
Message-ID: <40273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40273
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In #40259 a collision of `.pytest_cache` files was reported. These files should not exist in the first place. 

They only seem to be introduced when running `pytest` with `$out` as target, so

```
pytest $out
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40273
