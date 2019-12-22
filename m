From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPython: makeWrapperArgs should be an array
Date: Sun, 22 Dec 2019 03:27:37 +0000
Message-ID: <76158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76158
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to do 
```
preFixup = ''
  makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
'';
```

doesn't work.

Looking at https://github.com/NixOS/nixpkgs/blob/e7c568a0b0d6a54a384a8a32b8cf278d58d681a7/pkgs/development/interpreters/python/wrap.sh#L84 it's not an array.

I believe `qtWrapperArgs` and `gappsWrapperArgs` are all arrays and if the above example was changed to use them it would work.

I unfortunately changed and documented this expecting it work at https://github.com/NixOS/nixpkgs/pull/75465 and broke things.

See also https://github.com/NixOS/nixpkgs/issues/75844 and https://github.com/NixOS/nixpkgs/pull/75054#discussion_r357656916.

cc @jonringer  @FRidh 


**To Reproduce**
Build aforementioned expressions and notice their wrappers are incomplete when utilizing wrapPython.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76158
