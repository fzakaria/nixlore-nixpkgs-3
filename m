From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypi2nix - generating packages from pypi
Date: Mon, 12 Aug 2013 18:20:37 +0000
Message-ID: <815.c22513747@nixpkgs.nixlore.dev>
In-Reply-To: <815@nixpkgs.nixlore.dev>
References: <815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/815#issuecomment-22513747
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course, these are c library dependencies. I thought they were python modules (how silly of me). But what about this one:

```
+      "zope.testing": {
+        "buildInputs": [ "zope.location" ]
+      },
```

Zope is pure python, right?
