From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to handle cache files in environments such as gschemas.compiled
Date: Thu, 02 Jan 2014 20:19:53 +0000
Message-ID: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Motivation

Packages that depend on glib sometimes ship schemas that are compiled into `$out/share/glib-2.0/schemas/gschemas.compiled`. This raises conflicts once more than one such package is installed inside a profile.
# Proposal

Copy `gschemas.compiled` to a folder that is unique for package name and version. It would be implemented as setuphook to glib.

Example for `gitg-0.3.2`:

```
mv $out/share/glib-2.0/schemas/gschemas.compiled $out/share/glib-2.0/schemas/gitg-0.3.2/gschemas.compiled 
```

According to manual page of `glib-compile-schemas` command, it should still be able to find those files.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1455
