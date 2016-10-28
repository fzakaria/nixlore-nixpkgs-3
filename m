From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gringo fails to build in master
Date: Fri, 28 Oct 2016 16:02:21 +0000
Message-ID: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gringo-4.5-4 fails to build in the master branch

@cleverca22 helped me find out the commit creating the problem. It is f42a7068.
gringo depends on scons and for some reason the update of scons broke gringo.
Tagging @FRidh as well since he is the author of the commit.

If I understood the trace correctly, the error reported is `call of overloaded 'to_string(unsigned int)' is ambiguous`.
It happens in a function defined as such:

```
FWString AuxGen::uniqueName(char const *prefix) {
    return FWString(prefix + std::to_string((*auxNum)++));
}
```

and @cleverca22 suggests to patch this definition in the following way

```
FWString AuxGen::uniqueName(char const *prefix) {
    unsigned long x = (*auxNum)++;
    return FWString(prefix + std::to_string(x));
}
```

It still remains to understand how this commit could have created this problem...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19950
