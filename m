From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make pythonPackages self-referential
Date: Sat, 13 Apr 2013 06:53:13 +0000
Message-ID: <463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in python-packages.nix:

```
buildInputs = [ pythonPackages.nose ];
```

instead of:

```
buildInputs = [ nose ];
```

I think this was suggested by @shlevy a while ago and to my knowledge offers greater flexibility in changing what dependencies are used after pythonPackages has been assembled.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/463
