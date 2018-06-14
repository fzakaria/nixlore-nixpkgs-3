From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage: ships it's own curl with no SSL support
Date: Thu, 14 Jun 2018 03:24:35 +0000
Message-ID: <41955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found out `sage` i.e. SageMath comes with it's own `curl` binary that is compiled without ssl support, instead of linking the system `curl` as a dependency. 

having sagemath installed into the system and/or profile causes all other applications that call it from `PATH` to fail when accessing an https address.

original post:
```
curl/libcurl/git lacks SSL support
i.e. curl: option --ssl: the installed libcurl version doesn't support this

curl is no longer compiled with SSL support from nix binary cache
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41955
