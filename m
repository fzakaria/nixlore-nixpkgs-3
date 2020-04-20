From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: /tmp is not 1777 anymore
Date: Mon, 20 Apr 2020 05:44:16 +0000
Message-ID: <85596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85596
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After switching to a new configuration at HEAD, my `/tmp` stopped being 1777. The same issue shows up in a simple nixos test:

```
import ./make-test-python.nix ({ lib, ... }: with lib;
 
rec {
  name = "tmp";
 
  machine = {};
 
  testScript = ''
    machine.succeed("stat /tmp | grep 1777/drwxrwxrwt")
  '';
})
```

Fails at HEAD, succeeds with a rev from 3 days ago. git bisect shows 5291925fd2486175e781669412fa5a525da7602a as causing the problem.

**Expected behavior**
A writable /tmp.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85596
