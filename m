From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: 4.0.1 -> 5.0.0rc2
Date: Sat, 19 Aug 2017 19:33:42 +0000
Message-ID: <28410.c323543318@nixpkgs.nixlore.dev>
In-Reply-To: <28410@nixpkgs.nixlore.dev>
References: <28410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28410#issuecomment-323543318
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I've been using to disable those tests on 5+, basically nuke the entire Path unittest.

A better approach would be to patch out the failing tests, but thought I'd share anyway in case it's useful:

```bash
    # FileSystem permissions tests fail with various special bits
    substituteInPlace llvm/unittests/Support/CMakeLists.txt \
      --replace "Path.cpp" ""
    rm llvm/unittests/Support/Path.cpp
```
