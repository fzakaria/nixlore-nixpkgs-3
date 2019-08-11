From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] castxml: set correct -DCLANG_RESOURCE_DIR
Date: Sun, 11 Aug 2019 19:56:32 +0000
Message-ID: <66488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66488
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes #66456

According to the comment in [CastXML CMakeLists.txt](https://github.com/CastXML/CastXML/blob/67e01959e94c8579e339c0d3f7acbed658950383/CMakeLists.txt#L165-L173) this variable should point to the directory that contains `include/stddef.h`. This change fixes the variable, so now built package contains the file.

```
$ nix-build -A castxml
/nix/store/ry5fhfvi7ixn47a7i9pripn1fq1kbxwr-CastXML-0.2.0
$ ls result/share/castxml/clang/include/stddef.h
result/share/castxml/clang/include/stddef.h
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66488
base-commit: 81bddd62ca2fc3b76aa88d47caee9fc397937064
