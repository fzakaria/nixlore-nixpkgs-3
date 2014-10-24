From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: Add buildExternalNixExpression
Date: Fri, 24 Oct 2014 19:33:15 +0000
Message-ID: <4657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4657
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempt at answering/solving the "upstream nix expressions" question in http://lists.science.uu.nl/pipermail/nix-dev/2014-October/014734.html.

Please have a look and give some feedback :-)

---

This function is for building (external) packages that contain a
default.nix file in their sources.

Example usage:

```
  project-name = buildExternalNixExpression {
    src = fetchurl { ... };
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4657
base-commit: 4ecacf55b9fa2d2310e5c37e19f8c17cfb15b36e
