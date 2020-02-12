From: "lunaticare" <lunaticare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot start nix-shell with "waf" package
Date: Wed, 12 Feb 2020 09:06:15 +0000
Message-ID: <79909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79909
X-GitHub-Login: lunaticare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cannot start `nix-shell` environment with `waf` package.

**To Reproduce**
Steps to reproduce the behavior:
1. Add channel `nix-channel --add https://nixos.org/channels/nixos-19.09 nixos; nix-channel --update`
2. Start shell with waf package `nix-shell -I '<nixos>' -p waf`
3. See error message:
    ```
    bash:
    Redistribution and use in source and binary forms, with or without
    modification, are permitted provided that the following conditions
    are met:
    
    1. Redistributions of source code must retain the above copyright
       notice, this list of conditions and the following disclaimer.
    
    2. Redistributions in binary form must reproduce the above copyright
       notice, this list of conditions and the following disclaimer in the
       documentation and/or other materials provided with the distribution.
    
    3. The name of the author may not be used to endorse or promote products
       derived from this software without specific prior written permission.
    
    THIS SOFTWARE IS PROVIDED BY THE AUTHOR AS: File name too long
    ```
**Expected behavior**
New shell is started with `waf` command available.

**Additional context**
 I need `waf` tool for my project, looking for some way to get it.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(user): `"nixos-19.09.2036.c49da6435f3, nixpkgs-19.09pre194742.2633e93f3ec, nixpkgs-unstable-20.03pre212770.cc1ae9f21b9"`
 - channels(root): `"darwin, nixpkgs-19.09pre193666.44fb9ec8719"`
 - nixpkgs: `/Users/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79909
