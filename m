From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx serving nix store paths sets last-modified header to unix+1 timestamp
Date: Wed, 03 May 2017 14:04:00 +0000
Message-ID: <25485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25485
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you serve files from `/nix/store`, nginx will set last-modified header to unix timestamp 1. The result is that browser will cache indefinitely.

Not sure what we should do about it really, following nginx configuration helps:

```
          extraConfig = ''
            if_modified_since off;
            add_header Last-Modified "";
            etag off;
          '';
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25485
