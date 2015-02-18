From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Regenerate R modules and update mirrors
Date: Wed, 18 Feb 2015 19:52:04 +0000
Message-ID: <6432.c74935042@nixpkgs.nixlore.dev>
In-Reply-To: <6432@nixpkgs.nixlore.dev>
References: <6432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6432#issuecomment-74935042
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar, I can run test builds of the updated package set at http://hydra.cryp.to/jobset/nixpkgs/r-packages, but before I do it's important to make sure that the updated code actually evaluates. A simple way to test that is to run:

```
$ nix-env -qaP -A rPackages
```

Sometimes obsolete packages disappear from the set, but the `default.nix` still contains code that refers to the (now non-existent) attribute.
