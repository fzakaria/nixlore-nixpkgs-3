From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nearly all tests: added meta section
Date: Thu, 04 Jun 2015 13:09:42 +0000
Message-ID: <8163.c108893100@nixpkgs.nixlore.dev>
In-Reply-To: <8163@nixpkgs.nixlore.dev>
References: <8163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8163#issuecomment-108893100
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, but needs some work because actually those meta are not propagated to the final derivation.

```
$ nix-instantiate --eval nixos/tests/gnome3.nix -A meta.maintainers
error: attribute ‘maintainers’ in selection path ‘meta.maintainers’ not found
```
