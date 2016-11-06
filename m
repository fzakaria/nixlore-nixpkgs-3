From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wallabag: internal server error on settings page
Date: Sun, 06 Nov 2016 12:45:17 +0000
Message-ID: <20214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20214
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing internal variables with `getenv('WALLABAG_DATA')` seems to break CraueConfig's settings page. A different approach is needed…

Configuration: https://gist.github.com/schneefux/f1f945426fc37234067437eab61864c1

When trying to access "internal settings", this error pops up:
Unexpected "stylesheets" tag (expecting closing tag for the "block" tag defined near line 6) in "CraueConfigBundle::layout.html.twig" at line 6.

The log shows:
```
request.CRITICAL: Uncaught PHP Exception Twig_Error_Syntax: "Unexpected "stylesheets" tag (expecting closing tag for the "block" tag defined near line 6) in "CraueConfigBundle::layout.html.twig" at line 6." at /nix/store/gbp7riyzgw39sr11i3fxyrf98a2037lk-wallabag-2.1.2/vendor/twig/twig/lib/Twig/Parser.php line 172 {"exception":"[object] (Twig_Error_Syntax(code: 0): Unexpected \"stylesheets\" tag (expecting closing tag for the \"block\" tag defined near line 6) in \"CraueConfigBundle::layout.html.twig\" at line 6. at /nix/store/gbp7riyzgw39sr11i3fxyrf98a2037lk-wallabag-2.1.2/vendor/twig/twig/lib/Twig/Parser.php:172)"} []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20214
