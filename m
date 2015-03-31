From: "cwoac" <cwoac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to import xapian bindings in python.
Date: Tue, 31 Mar 2015 09:30:22 +0000
Message-ID: <7105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7105
X-GitHub-Login: cwoac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running 14.12 current. Relevant parts of configs:

```
  environment.systemPackages = with pkgs; [
    python27
    xapian
    xapianBindings
  ];

  nixpkgs.config =
  {
    xapian = {
      python = true;
      php = false;
      ruby = false;
    };
  };
```

The xapian modules have built OK, but when I run python and do `import xapian` I get a module not found. Looking through a strace of python I see it isn't looking in the xapian store directory.

Looking at the nix file for xapian I can see it is doing something that looks like it is trying to add itself to a search path, but my environment lacks anything that seems relevant. - Have I missed something I need to include in my environment / config somewhere? I couldn't see anything on the wiki...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7105
