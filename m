From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.contextvars: 2.2 -> 2.3
Date: Mon, 30 Jul 2018 17:03:25 +0000
Message-ID: <44234.r141627300@nixpkgs.nixlore.dev>
In-Reply-To: <44234@nixpkgs.nixlore.dev>
References: <44234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44234#pullrequestreview-141627300
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Btw, should we add something like
```
contextvars = if (pythonAtLeast "3.7") then null else callPackage ../development/python-modules/contextvars {};
```
to `python-packages.nix`?

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
