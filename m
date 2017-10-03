From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jq unable to load libonig.dylib
Date: Tue, 03 Oct 2017 23:57:47 +0000
Message-ID: <30070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30070
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

41b43b201e23f5f1f2ac943d04b896de7ab860a9 appears to have broken the dynamic linking for `jq` under darwin

```
clever@DU075 ~ $ /nix/store/sra05q5m0hkspyaxjj1qk9d4zyvngdln-jq-1.5/bin/jq 
dyld: Library not loaded: @executable_path/../lib/libonig.dylib
  Referenced from: /nix/store/sra05q5m0hkspyaxjj1qk9d4zyvngdln-jq-1.5/bin/jq
  Reason: image not found
Trace/BPT trap: 5
```

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30070
