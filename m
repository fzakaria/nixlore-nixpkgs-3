From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: junixsocket is awfully out of date
Date: Wed, 18 Mar 2020 22:31:05 +0000
Message-ID: <82889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82889
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
currently `junixsocket-1.3` is in nixpkgs, which is from 2014
since then the project has moved to GitHub and Maven (from Google Code and Ant)

An updated `default.nix`should carry sth. like
```
  name = "junixsocket";
  version = "2.3.2";

  src = fetchurl {
    url = "https://github.com/kohlschutter/junixsocket/archive/${name}-parent-${version}.tar.gz";
    sha256 = "0xggvh2zndlfspld5g184sfg42abg0ksqyk18b8c6878dhgc42ml";
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82889
