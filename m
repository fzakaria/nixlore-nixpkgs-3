From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove helpers from pythonPackages
Date: Wed, 19 Dec 2012 17:15:03 +0000
Message-ID: <69.c11538649@nixpkgs.nixlore.dev>
In-Reply-To: <69@nixpkgs.nixlore.dev>
References: <69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69#issuecomment-11538649
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pkgs.lib.filter (v: builtins.isAttrs v && v ? type && v.type == "derivation") (pkgs.lib.attrValues pkgs.pythonPackages);
```
