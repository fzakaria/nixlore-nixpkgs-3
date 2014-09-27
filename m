From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upstream Bug In Current Go Packages
Date: Sat, 27 Sep 2014 09:46:16 +0000
Message-ID: <4291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4291
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm failing to install any packages that depend on `Go` using `configuration.nix` or `nix-env`. When I try, I get

```
--- FAIL: TestParseInSydney (0.06 seconds)
     format_test.go:201: ParseInLocation(Feb 01 2013 EST, Sydney) = 2013-02-01 00:00:00 +0000 EST, want 2013-02-01 00:00:00 +1100 AEDT
```

This is a harmless upstream test bug triggered by the obsolete assumption about Australian TZ
abbreviations. See [this discussion](http://comments.gmane.org/gmane.comp.lang.go.general/137561) or [this commit message](https://code.google.com/p/go/source/detail?r=7dba9475ee72).

For example, I run into it when I do `nix-env -i consul` on the unstable channel. I can workaround it by installing the packages from [hydra](http://hydra.nixos.org/) but I prefer putting my packages in `configuration.nix` as it makes it more convenient to have the same setup on another system.

I have [just started using NixOS](https://github.com/NixOS/nixpkgs/issues/4290) so I'm still trying to familiarize myself with the various package management options available. I haven't finished going through the manuals yet but I saw some package override options there. However, it would be nice if someone who is already familiar with nixpkgs can quickly fix this so that these packages can just work without overrides.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4291
