From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: add mkUnset, mkOverrideUnset
Date: Thu, 15 Aug 2019 12:21:14 +0000
Message-ID: <63553.r275397163@nixpkgs.nixlore.dev>
In-Reply-To: <63553@nixpkgs.nixlore.dev>
References: <63553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63553#pullrequestreview-275397163
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This code does not push down the `unset` property down to any attributes within, for the simple reason that there is no attribute within.

The problem is that overriden properties are evaluated at the location of option declaration, and as such one cannot use `mkUnset` above a set of attribute to unset, like `mkOverride` or `mkIf`. Therefore the following test case would not work with the proposed patch:

```
{ options.foo.bar = mkOption { type = attrsOf int; … }
  config = mkMerge {
    (mkUnset)
    ({ foo = mkUnset; })
    # ({ foo.bar = mkUnset; })
    # ({ foo.bar.alpha = mkUnset; })
    ({ foo.bar.alpha = 1; })
  };
}
```
